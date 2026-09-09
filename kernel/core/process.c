#include "../include/process.h"
#include "../include/sync/atomic.h"
#include "../include/sync/rwlock.h"
#include "../include/vmm.h"
#include <stddef.h>

#define MAX_PROCESSES 64

static process_t process_table[MAX_PROCESSES];
static volatile uint64_t next_pid = 1;
static rwlock_t process_table_lock = RWLOCK_INIT;

static void process_destroy_callback(struct kobject* obj) {
    process_t* proc = (process_t*)obj;
    
    // In a real OS with kmalloc, we would free(proc) here.
    // For static allocation, we simply mark it as completely unused 
    // by resetting its PID.
    
    uint64_t flags = rwlock_write_acquire_irqsave(&process_table_lock);
    proc->pid = 0; // Marks slot as free
    rwlock_write_release_irqrestore(&process_table_lock, flags);
}

void process_subsystem_init(void) {
    for (int i = 0; i < MAX_PROCESSES; i++) {
        process_table[i].pid = 0;
    }
}

process_t* process_create(process_t* parent) {
    uint64_t flags = rwlock_write_acquire_irqsave(&process_table_lock);
    
    process_t* proc = NULL;
    for (int i = 0; i < MAX_PROCESSES; i++) {
        if (process_table[i].pid == 0) {
            proc = &process_table[i];
            
            // Allocate PID (safe inside rwlock write lock)
            proc->pid = next_pid++;
            break;
        }
    }
    
    if (!proc) {
        rwlock_write_release_irqrestore(&process_table_lock, flags);
        return NULL;
    }
    
    // Retain parent so it doesn't die while this child is alive
    if (parent) {
        kobject_retain(&parent->kobj);
    }
    
    // We hold the lock so the process is reserved. We can safely initialize it.
    kobject_init(&proc->kobj, KOBJECT_PROCESS, process_destroy_callback);
    spinlock_init(&proc->lock);
    proc->state = PROCESS_STATE_CREATED;
    proc->parent = parent;
    extern uint64_t os_cr3;
    proc->space = vmm_create_space();
    if (proc->space) {
        proc->pml4_phys = proc->space->pml4_phys;
    } else {
        proc->pml4_phys = os_cr3;
    }
    
    handle_table_init(&proc->handles);
    
    rwlock_write_release_irqrestore(&process_table_lock, flags);
    
    // Process starts with a refcount of 1 (from kobject_init).
    // It is up to the caller to manage this reference.
    return proc;
}

process_t* process_lookup_by_pid(uint64_t pid) {
    if (pid == 0) return NULL;
    
    uint64_t flags = rwlock_read_acquire_irqsave(&process_table_lock);
    
    for (int i = 0; i < MAX_PROCESSES; i++) {
        if (process_table[i].pid == pid) {
            process_t* proc = &process_table[i];
            if (kobject_try_retain(&proc->kobj)) {
                rwlock_read_release_irqrestore(&process_table_lock, flags);
                return proc;
            }
        }
    }
    
    rwlock_read_release_irqrestore(&process_table_lock, flags);
    return NULL;
}

void process_exit(process_t* proc) {
    if (!proc) return;
    
    uint64_t flags = spinlock_acquire_irqsave(&proc->lock);
    if (proc->state == PROCESS_STATE_DEAD) {
        spinlock_release_irqrestore(&proc->lock, flags);
        return; // Already dead
    }
    proc->state = PROCESS_STATE_DEAD;
    
    process_t* parent = proc->parent;
    proc->parent = NULL;
    
    spinlock_release_irqrestore(&proc->lock, flags);
    
    // Permanently seal the handle table against concurrent creation/duplication
    uint64_t hflags_dead = spinlock_acquire_irqsave(&proc->handles.lock);
    proc->handles.is_dead = true;
    spinlock_release_irqrestore(&proc->handles.lock, hflags_dead);
    
    // Close all handles inside the process's handle table
    for (uint32_t i = 1; i < MAX_HANDLES; i++) {
        // Forcefully close any valid handles
        // This requires grabbing the handle table lock internally, which handle_close does.
        // We must fabricate a handle_t, or we can just access the handle_table directly if we know it's dying.
        // For simplicity, we just use the public handle API by fabricating the handle_t.
        uint64_t hflags = spinlock_acquire_irqsave(&proc->handles.lock);
        bool valid = proc->handles.entries[i].valid;
        uint16_t gen = proc->handles.entries[i].generation;
        struct kobject* obj = proc->handles.entries[i].obj;
        if (valid) {
            proc->handles.entries[i].valid = false;
            proc->handles.entries[i].obj = NULL;
            spinlock_release_irqrestore(&proc->handles.lock, hflags);
            
            kobject_release(obj);
        } else {
            spinlock_release_irqrestore(&proc->handles.lock, hflags);
        }
    }
    
    if (parent) {
        kobject_release(&parent->kobj);
    }
    
    // Free address space
    if (proc->space) {
        vmm_destroy_space(proc->space);
        proc->space = NULL;
    }
}

uint64_t process_get_pid(process_t* proc) {
    if (!proc) return 0;
    // pid is constant for the lifetime of the process object
    return proc->pid;
}

// Phase 40: Memory Reclamation
void process_oom_kill_largest(void) {
    extern void print_serial(const char* str);
    extern void print_hex(uint64_t val);
    
    print_serial("[OOM] Out of memory! Invoking OOM killer...\n");
    
    uint64_t flags = rwlock_write_acquire_irqsave(&process_table_lock);
    
    process_t* victim = NULL;
    uint64_t max_rss = 0;
    
    for (int i = 0; i < MAX_PROCESSES; i++) {
        process_t* proc = &process_table[i];
        if (proc->pid != 0 && proc->state != PROCESS_STATE_DEAD && proc->space) {
            
            // Phase 40: Safe OOM Victim Selection
            // Caelum does not yet have safe cross-CPU thread termination.
            // If we tear down a process's address space while it is executing on another CPU,
            // that CPU will use-after-free the page tables and panic/triple fault.
            // Therefore, we must skip any process that has threads currently in a RUNNING state.
            extern bool process_has_active_threads(process_t* proc);
            if (process_has_active_threads(proc)) {
                continue;
            }
            
            // Furthermore, we skip kernel memory usages.
            // In Caelum, all userspace processes map their own PML4. 
            // If pml4_phys == os_cr3, it is a kernel thread.
            extern uint64_t os_cr3;
            if (proc->pml4_phys == os_cr3) {
                continue;
            }
            
            uint64_t rss = proc->space->rss_frames;
            if (rss > max_rss) {
                max_rss = rss;
                victim = proc;
            }
        }
    }
    
    if (victim) {
        kobject_retain(&victim->kobj);
    }
    
    rwlock_write_release_irqrestore(&process_table_lock, flags);
    
    if (victim) {
        print_serial("[OOM] Killing PID ");
        print_hex(victim->pid);
        print_serial(" with RSS ");
        print_hex(max_rss);
        print_serial(" frames\n");
        
        process_exit(victim);
        kobject_release(&victim->kobj);
    } else {
        print_serial("[OOM] No killable userspace processes found! System will panic.\n");
    }
}

// Phase 40: OOM Victim Reclaim Test
void test_oom_victim(void) {
    extern void print_serial(const char* str);
    extern void print_hex(uint64_t val);
    
    print_serial("[TEST] Running OOM Victim Adversarial Test...\n");
    
    // Create Process A (Small footprint)
    process_t* proc_a = process_create(NULL);
    // Create Process B (Large footprint)
    process_t* proc_b = process_create(NULL);
    
    // Map 2 pages in A
    vmo_t* vmo_a = vmo_create_anon(8192);
    extern void* pmm_alloc(void);
    vmo_a->frames[0] = (uint64_t)pmm_alloc();
    vmo_a->frames[1] = (uint64_t)pmm_alloc();
    vmm_map(proc_a->space, 0x1000000, 8192, VM_PROT_READ | VM_PROT_WRITE, vmo_a, 0);
    
    // Map 4 pages in B
    vmo_t* vmo_b = vmo_create_anon(16384);
    vmo_b->frames[0] = (uint64_t)pmm_alloc();
    vmo_b->frames[1] = (uint64_t)pmm_alloc();
    vmo_b->frames[2] = (uint64_t)pmm_alloc();
    vmo_b->frames[3] = (uint64_t)pmm_alloc();
    vmm_map(proc_b->space, 0x2000000, 16384, VM_PROT_READ | VM_PROT_WRITE, vmo_b, 0);
    
    // Verify RSS counts
    if (proc_a->space->rss_frames != 2 || proc_b->space->rss_frames != 4) {
        print_serial("[TEST] FAIL: Initial RSS accounting is incorrect.\n");
        return;
    }
    
    uint64_t pid_b = proc_b->pid;
    
    // Consume ALL physical memory to force OOM
    print_serial("[TEST] Driving PMM to exhaustion to trigger OOM killer...\n");
    
    // We allocate until exhaustion. 
    // We expect the OOM killer to select Process B and kill it, freeing its 4 pages and its page tables.
    void* latest_ptr = NULL;
    uint64_t iter = 0;
    while (1) {
        latest_ptr = pmm_alloc();
        if (!latest_ptr) break; 
        
        // When pmm_alloc() internal logic invokes OOM, it will kill B.
        // It will then retry the allocation. The retry will SUCCEED because B's memory was freed.
        // After that, we keep allocating until we exhaust AGAIN. 
        // Then it will kill A. Then it will exhaust AGAIN, and panic.
        // But we want to stop after we verify it killed B.
        
        // Wait, how do we know it killed B without hooking?
        // We can check proc_b->state after every allocation!
        if (proc_b->state == PROCESS_STATE_DEAD) {
            print_serial("[TEST] OOM killer successfully killed Process B!\n");
            break;
        }
        iter++;
    }
    
    if (proc_b->state != PROCESS_STATE_DEAD) {
        print_serial("[TEST] FAIL: OOM killer did not select Process B!\n");
        return;
    }
    
    if (proc_a->state == PROCESS_STATE_DEAD) {
        print_serial("[TEST] FAIL: OOM killer killed Process A instead of B!\n");
        return;
    }
    
    if (latest_ptr != NULL) {
        print_serial("[TEST] SUCCESS: pmm_alloc() successfully acquired a reclaimed frame!\n");
    } else {
        print_serial("[TEST] FAIL: pmm_alloc() failed despite killing a process.\n");
        return;
    }
    
    print_serial("[TEST] OOM VICTIM RECLAIM TEST PASSED.\n");
    
    // Halt instead of returning so we don't proceed with 0 memory.
    while (1) { __asm__ volatile("cli; hlt"); }
}
