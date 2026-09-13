#include "../include/thread.h"
#include "../include/sync/spinlock.h"
#include "../arch/x86_64/smp.h"
#include <stddef.h>

static spinlock_t run_queue_lock = SPINLOCK_INIT;

// Phase 47 Scheduling Queues
static thread_t* normal_run_queue_head = NULL;
static thread_t* background_run_queue_head = NULL;
static thread_t* background_run_queue_tail = NULL;

static uint64_t global_min_vruntime = 0;

uint64_t scheduler_get_min_vruntime(void) {
    uint64_t flags = spinlock_acquire_irqsave(&run_queue_lock);
    uint64_t val = global_min_vruntime;
    spinlock_release_irqrestore(&run_queue_lock, flags);
    return val;
}

void scheduler_enqueue(thread_t* thread) {
    if (!thread) return;
    
    uint64_t flags = spinlock_acquire_irqsave(&run_queue_lock);
    
    if (thread->state == THREAD_STATE_DEAD || thread->state == THREAD_STATE_BLOCKED) {
        spinlock_release_irqrestore(&run_queue_lock, flags);
        return;
    }

    thread->state = THREAD_STATE_RUNNABLE;
    thread->next_runnable = NULL;

    if (thread->sched_class == SCHED_CLASS_NORMAL) {
        // Normalize vruntime for waking/new threads to prevent starvation/gaming
        if (thread->vruntime < global_min_vruntime) {
            uint64_t w = thread->weight ? thread->weight : 1;
            uint64_t latency_bonus = (1000000ULL) / w; // One tick worth of bonus
            if (global_min_vruntime > latency_bonus) {
                // If it is severely lagging, catch it up to min_vruntime - bonus
                if (thread->vruntime < global_min_vruntime - latency_bonus) {
                    thread->vruntime = global_min_vruntime - latency_bonus;
                }
            } else {
                thread->vruntime = 0;
            }
        }
        
        // Enqueue sorted by vruntime (lowest first)
        if (!normal_run_queue_head || thread->vruntime < normal_run_queue_head->vruntime) {
            thread->next_runnable = normal_run_queue_head;
            normal_run_queue_head = thread;
        } else {
            thread_t* curr = normal_run_queue_head;
            while (curr->next_runnable && curr->next_runnable->vruntime <= thread->vruntime) {
                curr = curr->next_runnable;
            }
            thread->next_runnable = curr->next_runnable;
            curr->next_runnable = thread;
        }
        
        // Update global min_vruntime (must not decrease)
        if (normal_run_queue_head->vruntime > global_min_vruntime) {
            global_min_vruntime = normal_run_queue_head->vruntime;
        }
    } else { // SCHED_CLASS_BACKGROUND
        if (!background_run_queue_head) {
            background_run_queue_head = thread;
            background_run_queue_tail = thread;
        } else {
            background_run_queue_tail->next_runnable = thread;
            background_run_queue_tail = thread;
        }
    }
    
    spinlock_release_irqrestore(&run_queue_lock, flags);
}

thread_t* scheduler_dequeue(void) {
    uint64_t flags = spinlock_acquire_irqsave(&run_queue_lock);
    thread_t* next = NULL;
    
    if (normal_run_queue_head) {
        next = normal_run_queue_head;
        normal_run_queue_head = next->next_runnable;
        
        if (normal_run_queue_head && normal_run_queue_head->vruntime > global_min_vruntime) {
            global_min_vruntime = normal_run_queue_head->vruntime;
        }
    } else if (background_run_queue_head) {
        next = background_run_queue_head;
        background_run_queue_head = next->next_runnable;
        if (!background_run_queue_head) {
            background_run_queue_tail = NULL;
        }
    }
    
    if (next) {
        next->next_runnable = NULL;
        next->state = THREAD_STATE_RUNNING;
    }
    
    spinlock_release_irqrestore(&run_queue_lock, flags);
    return next;
}

extern void thread_switch(thread_t* prev, thread_t* next);

void scheduler_yield(bool is_timer_tick) {
    uint64_t flags = spinlock_acquire_irqsave(&run_queue_lock);
    
    thread_t* current = thread_get_current();
    
    // Timer tick vruntime accounting
    if (is_timer_tick && current && current->state == THREAD_STATE_RUNNING && current->sched_class == SCHED_CLASS_NORMAL) {
        // vruntime grows inversely to weight. Base scale 1000000 for one tick.
        uint64_t w = current->weight ? current->weight : 1;
        uint64_t increment = (1000000ULL) / w;
        current->vruntime += increment;
    }
    
    thread_t* next = NULL;
    if (normal_run_queue_head) {
        next = normal_run_queue_head;
        normal_run_queue_head = next->next_runnable;
        if (normal_run_queue_head && normal_run_queue_head->vruntime > global_min_vruntime) {
            global_min_vruntime = normal_run_queue_head->vruntime;
        }
    } else if (background_run_queue_head) {
        next = background_run_queue_head;
        background_run_queue_head = next->next_runnable;
        if (!background_run_queue_head) {
            background_run_queue_tail = NULL;
        }
    }
    
    if (!next) {
        if (current && current->state == THREAD_STATE_DEAD) {
            uint32_t lo, hi;
            __asm__ volatile ("rdmsr" : "=a"(lo), "=d"(hi) : "c"(0xC0000101));
            uint64_t gs_base = ((uint64_t)hi << 32) | lo;
            struct cpu_local_data* cld = (struct cpu_local_data*)gs_base;
            
            extern void thread_reap_and_halt(thread_t* thread, uint64_t new_rsp);
            spinlock_release_irqrestore(&run_queue_lock, flags);
            thread_reap_and_halt(current, cld->graveyard_stack_top);
        }
        spinlock_release_irqrestore(&run_queue_lock, flags);
        return;
    }
    
    next->next_runnable = NULL;
    next->state = THREAD_STATE_RUNNING;
    
    if (current && current->state == THREAD_STATE_RUNNING) {
        current->state = THREAD_STATE_RUNNABLE;
    }
    
    spinlock_release_irqrestore(&run_queue_lock, flags);
    
    thread_switch(current, next);
}

void timer_interrupt_handler(void* interrupt_frame) {
    (void)interrupt_frame;
    
    extern void lapic_send_eoi(void);
    lapic_send_eoi();
    
    scheduler_yield(true);
}
