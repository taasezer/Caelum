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
