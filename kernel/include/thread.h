#ifndef THREAD_H
#define THREAD_H

#include "object.h"
#include "process.h"
#include "sync/spinlock.h"
#include <stdint.h>
#include <stdbool.h>

#define THREAD_STATE_CREATED 0
#define THREAD_STATE_RUNNING 1
#define THREAD_STATE_BLOCKED 2
#define THREAD_STATE_DEAD    3
#define THREAD_STATE_RUNNABLE 4

#define SCHED_CLASS_NORMAL     0
#define SCHED_CLASS_BACKGROUND 1

#define SCHED_WEIGHT_DEFAULT 1024
#define SCHED_WEIGHT_MIN     1
#define SCHED_WEIGHT_MAX     65536

typedef struct thread {
    struct kobject kobj; // Must be first member for casting
    uint64_t tid;
    struct process* owner;
    
    spinlock_t lock;
    int state;
    bool is_user_thread;
    uint64_t tls_base;
    
    // Phase 26: Context switching
    uint64_t kernel_stack_base;
    uint64_t rsp;
    bool fpu_initialized;
    uint8_t fpu_state[512] __attribute__((aligned(16)));
    
    // Phase 47: Scheduling Classes
    struct thread* next_runnable;
    int sched_class;
    uint64_t weight;
    uint64_t vruntime;
    uint64_t ticks;
    uint64_t yields;
    uint64_t context_switches;
    uint64_t exec_start;
    uint64_t runtime_total;

    // Phase 48: SMP Scheduling & Affinity
    uint64_t cpu_affinity;
    uint32_t assigned_cpu;

    // Phase 49: NUMA Scheduling
    uint32_t preferred_node;
} thread_t;

void thread_subsystem_init(void);

thread_t* thread_create(struct process* owner, bool is_user, void (*entry_point)(void*), void* arg);
thread_t* thread_lookup_by_tid(uint64_t tid);
void thread_exit(thread_t* thread);
uint64_t thread_get_tid(thread_t* thread);

// Phase 48: CPU Affinity and Migration
void thread_set_affinity(thread_t* thread, uint64_t affinity_mask);
uint64_t thread_get_affinity(const thread_t* thread);
bool scheduler_migrate_thread(thread_t* thread, uint32_t target_cpu);

// Phase 49: NUMA Locality
void thread_set_preferred_node(thread_t* thread, uint32_t node_id);
uint32_t thread_get_preferred_node(const thread_t* thread);
void thread_bind_memory_locality(thread_t* thread, uint64_t phys_addr);
uint32_t scheduler_select_target_cpu(thread_t* thread);

// Context switching (implemented in arch-specific assembly)
void arch_context_switch(uint64_t* old_rsp, uint64_t new_rsp, uint64_t cr3);

// High level thread switch
void thread_switch(thread_t* prev, thread_t* next);

// Get current thread
thread_t* thread_get_current(void);

#endif // THREAD_H
