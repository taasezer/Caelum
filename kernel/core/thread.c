#include "../include/thread.h"
#include "../include/process.h"
#include "../include/vmm.h"
#include "../include/sync/rwlock.h"
#include "../include/sync/spinlock.h"
#include "../arch/x86_64/smp.h"
#include <stddef.h>

#define MAX_THREADS 256

static thread_t thread_table[MAX_THREADS];
static uint8_t thread_stacks[MAX_THREADS][8192] __attribute__((aligned(16)));
static uint64_t next_tid = 1;
static rwlock_t thread_table_lock = RWLOCK_INIT;

extern void thread_start_stub(void);

static void thread_destroy_callback(struct kobject* obj) {
    thread_t* thread = (thread_t*)obj;
    
    if (thread->owner) {
        kobject_release(&thread->owner->kobj);
        thread->owner = NULL;
    }
    
    uint64_t flags = rwlock_write_acquire_irqsave(&thread_table_lock);
    thread->tid = 0; // Marks slot as free
    rwlock_write_release_irqrestore(&thread_table_lock, flags);
}

void thread_subsystem_init(void) {
    for (int i = 0; i < MAX_THREADS; i++) {
        thread_table[i].tid = 0;
    }
}

thread_t* thread_create(struct process* owner, bool is_user, void (*entry_point)(void*), void* arg) {
    // Retain owner process so it doesn't die while this thread is alive
    if (owner) {
        uint64_t owner_flags = spinlock_acquire_irqsave(&owner->lock);
        if (owner->state == PROCESS_STATE_DEAD) {
            spinlock_release_irqrestore(&owner->lock, owner_flags);
            return NULL;
        }
        kobject_retain(&owner->kobj);
        spinlock_release_irqrestore(&owner->lock, owner_flags);
    }
    
    uint64_t flags = rwlock_write_acquire_irqsave(&thread_table_lock);
    
    thread_t* thread = NULL;
    int thread_idx = -1;
    for (int i = 0; i < MAX_THREADS; i++) {
        if (thread_table[i].tid == 0) {
            thread = &thread_table[i];
            thread_idx = i;
            
            thread->tid = next_tid++;
            
            // Phase 47: Scheduling fields
            thread->sched_class = SCHED_CLASS_NORMAL;
            thread->weight = SCHED_WEIGHT_DEFAULT;
            
            // For now, new threads get 0, but they should get min_vruntime.
            // We will do this via a scheduler function or just extern it.
            extern uint64_t scheduler_get_min_vruntime(void);
            thread->vruntime = scheduler_get_min_vruntime();
            
            break;
        }
    }
    
    if (!thread) {
        rwlock_write_release_irqrestore(&thread_table_lock, flags);
        if (owner) {
            kobject_release(&owner->kobj);
        }
        return NULL;
    }
    
    // Initialize
    kobject_init(&thread->kobj, KOBJECT_THREAD, thread_destroy_callback);
    spinlock_init(&thread->lock);
    thread->state = THREAD_STATE_CREATED;
    thread->owner = owner;
    thread->is_user_thread = is_user;
    thread->tls_base = 0;
    
    // Phase 47: Initialize scheduling counters
    thread->next_runnable = NULL;
    thread->sched_class = SCHED_CLASS_NORMAL;
    thread->weight = SCHED_WEIGHT_DEFAULT;
    
    extern uint64_t scheduler_get_min_vruntime(void);
    thread->vruntime = scheduler_get_min_vruntime();
    
    thread->ticks = 0;
    thread->yields = 0;
    thread->context_switches = 0;
    thread->exec_start = 0;
    thread->runtime_total = 0;
    
    // Phase 48: Default affinity is all CPUs; unassigned initially
    thread->cpu_affinity = ~0ULL;
    thread->assigned_cpu = (uint32_t)-1;
    
    // Phase 49: Initialize preferred NUMA node from current CPU node (with safe fallback to 0)
    extern uint32_t smp_get_current_node(void);
    extern uint32_t numa_get_node_count(void);
    uint32_t cur_node = smp_get_current_node();
    if (cur_node >= numa_get_node_count()) {
        cur_node = 0;
    }
    thread->preferred_node = cur_node;
    
    // Phase 26: Initialize pristine FPU context
    thread->kernel_stack_base = (uint64_t)&thread_stacks[thread_idx][0];
    
    // Explicitly zero the complete 512-byte FXSAVE area
    for (int i = 0; i < 512; i++) {
        thread->fpu_state[i] = 0;
    }
    // Set mandatory architectural defaults required by fxrstor
    *((uint16_t*)&thread->fpu_state[0]) = 0x037F; // FCW: round to nearest, mask all exceptions
    *((uint32_t*)&thread->fpu_state[24]) = 0x1F80; // MXCSR: mask all exceptions
    thread->fpu_initialized = true;
    
    // Set up the initial stack frame for arch_context_switch
    uint64_t* stack = (uint64_t*)(thread->kernel_stack_base + 8192);
    
    *(--stack) = (uint64_t)thread_start_stub; // Return address (RIP)
    *(--stack) = 0x0002; // RFLAGS (bit 1=1, IF=0: interrupts disabled until thread_start_stub calls sti)
    *(--stack) = 0; // RBP
    *(--stack) = 0; // RBX
    *(--stack) = (uint64_t)entry_point; // R12
    *(--stack) = (uint64_t)arg;         // R13
    *(--stack) = 0; // R14
    *(--stack) = 0; // R15
    
    thread->rsp = (uint64_t)stack;
    
    rwlock_write_release_irqrestore(&thread_table_lock, flags);
    
    return thread;
}

thread_t* thread_lookup_by_tid(uint64_t tid) {
    if (tid == 0) return NULL;
    
    uint64_t flags = rwlock_read_acquire_irqsave(&thread_table_lock);
    
    for (int i = 0; i < MAX_THREADS; i++) {
        if (thread_table[i].tid == tid) {
            thread_t* thread = &thread_table[i];
            if (kobject_try_retain(&thread->kobj)) {
                rwlock_read_release_irqrestore(&thread_table_lock, flags);
                return thread;
            }
        }
    }
    
    rwlock_read_release_irqrestore(&thread_table_lock, flags);
    return NULL;
}

void thread_exit(thread_t* thread) {
    if (!thread) return;
    
    uint64_t flags = spinlock_acquire_irqsave(&thread->lock);
    if (thread->state == THREAD_STATE_DEAD) {
        spinlock_release_irqrestore(&thread->lock, flags);
        return; // Already dead
    }
    thread->state = THREAD_STATE_DEAD;
    
    struct process* owner = thread->owner;
    thread->owner = NULL; // Clear owner reference
    
    spinlock_release_irqrestore(&thread->lock, flags);
    
    if (owner) {
        kobject_release(&owner->kobj);
    }
}

uint64_t thread_get_tid(thread_t* thread) {
    if (!thread) return 0;
    return thread->tid;
}

// This is called by thread_start_stub if the entry function returns.
void thread_return_handler(void) {
    struct cpu_local_data* cld = get_cpu_local();
    thread_t* current = cld ? cld->current_thread : NULL;
    
    // Transition thread to DEAD and release owner process reference
    thread_exit(current);
    
    // Yield into scheduler so any queued runnable thread is scheduled,
    // or if none exists, the CPU safely transitions to its graveyard stack and reaps current.
    extern void scheduler_yield(bool is_tick);
    scheduler_yield(false);
}

// Phase 46 deferred enqueueing helper
// Phase 48: Uses local enqueue to keep prev thread on same CPU
void thread_deferred_enqueue(void) {
    struct cpu_local_data* cld = get_cpu_local();
    if (!cld) return;
    
    thread_t* previous = cld->prev_thread;
    if (previous) {
        cld->prev_thread = NULL;
        if (previous->state == THREAD_STATE_RUNNABLE) {
            // Re-enqueue on LOCAL CPU (or target CPU if migrating)
            extern void scheduler_enqueue(thread_t* thread);
            scheduler_enqueue(previous);
        } else if (previous->state == THREAD_STATE_DEAD) {
            kobject_release(&previous->kobj);
        }
    }
}

void thread_switch(thread_t* prev, thread_t* next) {
    if (!next || prev == next) return;
    
    // CPU local data update
    struct cpu_local_data* cld = get_cpu_local();
    
    cld->current_thread = next;
    cld->prev_thread = prev; // Phase 46 deferred enqueueing
    
    if (next) {
        next->context_switches++;
    }
    
    // Phase 42: Update RSP0 for Ring-3 exception handling
    cld->tss.rsp0 = next->kernel_stack_base + 8192;
    
    // FPU State Save/Restore
    if (prev) {
        __asm__ volatile ("fxsave %0" : "=m"(prev->fpu_state));
    }
    __asm__ volatile ("fxrstor %0" : : "m"(next->fpu_state));
    
    // Always pass the incoming thread's authoritative CR3 (process vm_space or kernel os_cr3).
    // arch_context_switch compares %rdx against hardware %cr3 and skips reloading if identical.
    extern uint64_t os_cr3;
    uint64_t cr3 = (next->owner && next->owner->space) ? next->owner->space->pml4_phys : os_cr3;
    
    extern void arch_context_switch(uint64_t* old_rsp, uint64_t new_rsp, uint64_t cr3);
    if (prev) {
        arch_context_switch(&prev->rsp, next->rsp, cr3);
    } else {
        uint64_t dummy_rsp;
        arch_context_switch(&dummy_rsp, next->rsp, cr3);
    }
    
    // --- AFTER SWITCH ---
    // We are now running on 'next' thread!
    // Note: If 'next' is a newly created thread, arch_context_switch returns to thread_start_stub,
    // which MUST also call thread_deferred_enqueue() to handle the previous thread!
    thread_deferred_enqueue();
}

thread_t* thread_get_current(void) {
    struct cpu_local_data* cld = get_cpu_local();
    if (!cld) return NULL;
    return cld->current_thread;
}

// Phase 40: Used by OOM killer to avoid destroying actively executing processes.
// True if the process has any threads in THREAD_STATE_RUNNING.
bool process_has_active_threads(struct process* proc) {
    if (!proc) return false;
    
    uint64_t flags = rwlock_read_acquire_irqsave(&thread_table_lock);
    bool active = false;
    for (int i = 0; i < MAX_THREADS; i++) {
        if (thread_table[i].tid != 0 && thread_table[i].owner == proc) {
            if (thread_table[i].state == THREAD_STATE_RUNNING) {
                active = true;
                break;
            }
        }
    }
    rwlock_read_release_irqrestore(&thread_table_lock, flags);
    return active;
}

// Phase 48: CPU Affinity (kernel-internal SMP primitive; validated against online CPUs)
void thread_set_affinity(thread_t* thread, uint64_t affinity_mask) {
    if (!thread || affinity_mask == 0) return;
    
    uint64_t online_mask = 0;
    uint32_t count = __atomic_load_n(&online_cpu_count, __ATOMIC_ACQUIRE);
    for (uint32_t i = 0; i < count && i < MAX_CPUS; i++) {
        if (all_cpu_data[i] && __atomic_load_n(&all_cpu_data[i]->scheduler_ready, __ATOMIC_ACQUIRE)) {
            online_mask |= (1ULL << i);
        }
    }
    
    uint64_t valid_mask = affinity_mask & online_mask;
    if (valid_mask == 0) return;
    
    __atomic_store_n(&thread->cpu_affinity, valid_mask, __ATOMIC_SEQ_CST);
    
    // If runnable or running on a disallowed CPU, migrate it immediately using NUMA-aware target selection
    uint32_t assigned = __atomic_load_n(&thread->assigned_cpu, __ATOMIC_ACQUIRE);
    int state = __atomic_load_n(&thread->state, __ATOMIC_ACQUIRE);
    if ((state == THREAD_STATE_RUNNABLE || state == THREAD_STATE_RUNNING) && assigned < MAX_CPUS) {
        if ((valid_mask & (1ULL << assigned)) == 0) {
            uint32_t best = scheduler_select_target_cpu(thread);
            if ((valid_mask & (1ULL << best)) != 0 && scheduler_migrate_thread(thread, best)) {
                return;
            }
            for (uint32_t i = 0; i < count && i < MAX_CPUS; i++) {
                if ((valid_mask & (1ULL << i)) != 0 &&
                    all_cpu_data[i] &&
                    __atomic_load_n(&all_cpu_data[i]->scheduler_ready, __ATOMIC_ACQUIRE)) {
                    if (scheduler_migrate_thread(thread, i)) {
                        break;
                    }
                }
            }
        }
    }
}

uint64_t thread_get_affinity(const thread_t* thread) {
    if (!thread) return 0;
    return __atomic_load_n(&thread->cpu_affinity, __ATOMIC_ACQUIRE);
}

void thread_set_preferred_node(thread_t* thread, uint32_t node_id) {
    if (!thread) return;
    extern uint32_t numa_get_node_count(void);
    uint32_t num_nodes = numa_get_node_count();
    if (node_id >= num_nodes) return;
    __atomic_store_n(&thread->preferred_node, node_id, __ATOMIC_SEQ_CST);
}

uint32_t thread_get_preferred_node(const thread_t* thread) {
    if (!thread) return 0;
    extern uint32_t numa_get_node_count(void);
    uint32_t node_id = __atomic_load_n(&thread->preferred_node, __ATOMIC_ACQUIRE);
    return (node_id < numa_get_node_count()) ? node_id : 0;
}

void thread_bind_memory_locality(thread_t* thread, uint64_t phys_addr) {
    if (!thread) return;
    extern uint32_t numa_node_for_phys_addr(uint64_t phys_addr);
    uint32_t node_id = numa_node_for_phys_addr(phys_addr);
    thread_set_preferred_node(thread, node_id);
}

// Ensure syscall.S offset expectation is met
_Static_assert(__builtin_offsetof(struct thread, kernel_stack_base) == 56, "thread->kernel_stack_base offset must be 56 for syscall.S");

