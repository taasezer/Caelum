#include "../include/thread.h"
#include "../include/sync/spinlock.h"
#include "../arch/x86_64/smp.h"
#include <stddef.h>

static spinlock_t run_queue_lock = SPINLOCK_INIT;
static thread_t* run_queue_head = NULL;
static thread_t* run_queue_tail = NULL;

extern void kernel_print(const char* msg);

void scheduler_enqueue(thread_t* thread) {
    if (!thread) return;
    
    uint64_t flags = spinlock_acquire_irqsave(&run_queue_lock);
    
    if (thread->state == THREAD_STATE_DEAD || thread->state == THREAD_STATE_BLOCKED) {
        spinlock_release_irqrestore(&run_queue_lock, flags);
        return;
    }

    thread->state = THREAD_STATE_RUNNABLE;
    thread->next_runnable = NULL;

    if (!run_queue_head) {
        run_queue_head = thread;
        run_queue_tail = thread;
    } else {
        run_queue_tail->next_runnable = thread;
        run_queue_tail = thread;
    }
    
    spinlock_release_irqrestore(&run_queue_lock, flags);
}

thread_t* scheduler_dequeue(void) {
    uint64_t flags = spinlock_acquire_irqsave(&run_queue_lock);
    
    if (!run_queue_head) {
        spinlock_release_irqrestore(&run_queue_lock, flags);
        return NULL;
    }
    
    thread_t* next = run_queue_head;
    run_queue_head = next->next_runnable;
    if (!run_queue_head) {
        run_queue_tail = NULL;
    }
    
    next->next_runnable = NULL;
    next->state = THREAD_STATE_RUNNING;
    
    spinlock_release_irqrestore(&run_queue_lock, flags);
    return next;
}

extern void thread_switch(thread_t* prev, thread_t* next);

void scheduler_yield(void) {
    uint64_t flags = spinlock_acquire_irqsave(&run_queue_lock);
    
    thread_t* current = thread_get_current();
    
    if (!run_queue_head) {
        if (current && current->state == THREAD_STATE_DEAD) {
            // No other threads to run, and current is dead.
            // CPU must idle on the graveyard stack.
            uint32_t lo, hi;
            __asm__ volatile ("rdmsr" : "=a"(lo), "=d"(hi) : "c"(0xC0000101)); // MSR_GS_BASE
            uint64_t gs_base = ((uint64_t)hi << 32) | lo;
            struct cpu_local_data* cld = (struct cpu_local_data*)gs_base;
            
            extern void thread_reap_and_halt(thread_t* thread, uint64_t new_rsp);
            
            // Release lock before we die!
            spinlock_release_irqrestore(&run_queue_lock, flags);
            thread_reap_and_halt(current, cld->graveyard_stack_top);
        }
        // Nothing else to run, but current is not dead. Just return.
        spinlock_release_irqrestore(&run_queue_lock, flags);
        return;
    }
    
    thread_t* next = run_queue_head;
    run_queue_head = next->next_runnable;
    if (!run_queue_head) run_queue_tail = NULL;
    next->next_runnable = NULL;
    next->state = THREAD_STATE_RUNNING;
    
    if (current && current->state == THREAD_STATE_RUNNING) {
        current->state = THREAD_STATE_RUNNABLE;
    }
    
    spinlock_release_irqrestore(&run_queue_lock, flags);
    
    thread_switch(current, next);
}

// Timer interrupt handler called directly from isr32 in assembly
void timer_interrupt_handler(void* interrupt_frame) {
    (void)interrupt_frame;
    
    extern void lapic_send_eoi(void);
    lapic_send_eoi();
    
    scheduler_yield();
}

