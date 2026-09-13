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

typedef struct thread {
    struct kobject kobj; // Must be first member for casting
    uint64_t tid;
    struct process* owner;
    
    spinlock_t lock;
    int state;
    bool is_user_thread;
    uint64_t tls_base;
    
    // Phase 26: Context switching
    uint64_t kernel_stack_base; // Base of the allocated kernel stack
    uint64_t rsp;               // Current stack pointer (saved during context switch)
    bool fpu_initialized;       // True if fpu_state contains a valid saved state
    uint8_t fpu_state[512] __attribute__((aligned(16))); // Basic fxsave region
    
    // Phase 46: Scheduler Run Queue
    struct thread* next_runnable;
} thread_t;

void thread_subsystem_init(void);

thread_t* thread_create(struct process* owner, bool is_user, void (*entry_point)(void*), void* arg);
thread_t* thread_lookup_by_tid(uint64_t tid);
void thread_exit(thread_t* thread);
uint64_t thread_get_tid(thread_t* thread);

// Context switching (implemented in arch-specific assembly)
void arch_context_switch(uint64_t* old_rsp, uint64_t new_rsp, uint64_t cr3);

// High level thread switch
void thread_switch(thread_t* prev, thread_t* next);

// Get current thread
thread_t* thread_get_current(void);

#endif // THREAD_H
