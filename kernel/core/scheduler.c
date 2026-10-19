#include "../include/thread.h"
#include "../include/sync/spinlock.h"
#include "../arch/x86_64/smp.h"
#include <stddef.h>

// Phase 48: Per-CPU runqueue locks (one per logical CPU)
static spinlock_t rq_locks[MAX_CPUS] = { [0 ... MAX_CPUS-1] = SPINLOCK_INIT };

// Phase 48: Global CPU tracking
struct cpu_local_data* all_cpu_data[MAX_CPUS];
uint32_t online_cpu_count = 0;

static inline uint64_t read_tsc(void) {
    uint32_t lo, hi;
    __asm__ volatile ("rdtsc" : "=a"(lo), "=d"(hi));
    return ((uint64_t)hi << 32) | lo;
}

// ============================================================
// Per-CPU Runqueue Operations (caller must hold rq_locks[cpu_id])
// ============================================================

static void rq_enqueue_normal(struct run_queue* rq, thread_t* thread) {
    thread->next_runnable = NULL;
    
    // Normalize vruntime for waking/new threads
    uint64_t w = thread->weight;
    if (w < SCHED_WEIGHT_MIN) w = SCHED_WEIGHT_MIN;
    if (w > SCHED_WEIGHT_MAX) w = SCHED_WEIGHT_MAX;
    
    uint64_t latency_bonus = (2000000ULL * SCHED_WEIGHT_DEFAULT) / w;
    if (thread->vruntime < rq->local_min_vruntime) {
        if (rq->local_min_vruntime > latency_bonus) {
            if (thread->vruntime < rq->local_min_vruntime - latency_bonus) {
                thread->vruntime = rq->local_min_vruntime - latency_bonus;
            }
        } else {
            thread->vruntime = rq->local_min_vruntime;
        }
    }
    
    // Sorted insertion by vruntime (lowest first)
    if (!rq->normal_head || thread->vruntime < rq->normal_head->vruntime) {
        thread->next_runnable = rq->normal_head;
        rq->normal_head = thread;
    } else {
        thread_t* curr = rq->normal_head;
        while (curr->next_runnable && curr->next_runnable->vruntime <= thread->vruntime) {
            curr = curr->next_runnable;
        }
        thread->next_runnable = curr->next_runnable;
        curr->next_runnable = thread;
    }
    
    rq->normal_count++;
    rq->normal_weight_sum += w;
}

static void rq_enqueue_background(struct run_queue* rq, thread_t* thread) {
    thread->next_runnable = NULL;
    if (!rq->bg_head) {
        rq->bg_head = thread;
        rq->bg_tail = thread;
    } else {
        rq->bg_tail->next_runnable = thread;
        rq->bg_tail = thread;
    }
}

static thread_t* rq_dequeue_normal(struct run_queue* rq) {
    if (!rq->normal_head) return NULL;
    thread_t* t = rq->normal_head;
    rq->normal_head = t->next_runnable;
    t->next_runnable = NULL;
    rq->normal_count--;
    
    uint64_t w = t->weight;
    if (w < SCHED_WEIGHT_MIN) w = SCHED_WEIGHT_MIN;
    if (w > SCHED_WEIGHT_MAX) w = SCHED_WEIGHT_MAX;
    if (rq->normal_weight_sum >= w) rq->normal_weight_sum -= w;
    else rq->normal_weight_sum = 0;
    
    return t;
}

static thread_t* rq_dequeue_background(struct run_queue* rq) {
    if (!rq->bg_head) return NULL;
    thread_t* t = rq->bg_head;
    rq->bg_head = t->next_runnable;
    if (!rq->bg_head) rq->bg_tail = NULL;
    t->next_runnable = NULL;
    return t;
}

// ============================================================
// Global Min Vruntime (approximation across all online CPUs)
// ============================================================

uint64_t scheduler_get_min_vruntime(void) {
    uint64_t global_min = (uint64_t)-1;
    for (uint32_t i = 0; i < online_cpu_count && i < MAX_CPUS; i++) {
        if (all_cpu_data[i] && all_cpu_data[i]->scheduler_ready) {
            uint64_t flags = spinlock_acquire_irqsave(&rq_locks[i]);
            uint64_t v = all_cpu_data[i]->rq.local_min_vruntime;
            spinlock_release_irqrestore(&rq_locks[i], flags);
            if (v < global_min) global_min = v;
        }
    }
    return (global_min == (uint64_t)-1) ? 0 : global_min;
}

// ============================================================
// CPU Placement: Find best CPU respecting CPU affinity
// ============================================================

static uint32_t find_target_cpu(thread_t* thread) {
    struct cpu_local_data* local = get_cpu_local();
    uint32_t local_id = local ? local->cpu_id : 0;
    uint64_t affinity = thread ? thread->cpu_affinity : ~0ULL;
    if (affinity == 0) affinity = ~0ULL;
    
    // If thread has an explicitly assigned CPU and that CPU is allowed by affinity:
    if (thread && thread->assigned_cpu < MAX_CPUS && (affinity & (1ULL << thread->assigned_cpu)) != 0) {
        struct cpu_local_data* assigned_cld = all_cpu_data[thread->assigned_cpu];
        if (assigned_cld && assigned_cld->scheduler_ready) {
            return thread->assigned_cpu;
        }
    }
    
    uint32_t best_cpu = (uint32_t)-1;
    uint32_t best_count = (uint32_t)-1;
    
    for (uint32_t i = 0; i < online_cpu_count && i < MAX_CPUS; i++) {
        if ((affinity & (1ULL << i)) == 0) continue; // Respect affinity
        struct cpu_local_data* cld = all_cpu_data[i];
        if (!cld || !cld->scheduler_ready) continue;
        
        uint32_t count = cld->rq.normal_count;
        if (!cld->current_thread && count == 0) {
            // Completely idle CPU matching affinity
            return i;
        }
        
        if (count < best_count) {
            best_count = count;
            best_cpu = i;
        }
    }
    
    if (best_cpu != (uint32_t)-1) return best_cpu;
    
    // Fallback: local CPU if allowed, else first allowed CPU, else 0
    if ((affinity & (1ULL << local_id)) != 0) return local_id;
    for (uint32_t i = 0; i < online_cpu_count && i < MAX_CPUS; i++) {
        if ((affinity & (1ULL << i)) != 0) return i;
    }
    return 0;
}

// ============================================================
// Public Enqueue: Places thread on appropriate per-CPU runqueue
// ============================================================

void scheduler_enqueue(thread_t* thread) {
    if (!thread) return;
    
    if (thread->state == THREAD_STATE_DEAD || thread->state == THREAD_STATE_BLOCKED) {
        return;
    }

    thread->state = THREAD_STATE_RUNNABLE;
    thread->next_runnable = NULL;
    
    uint32_t target = find_target_cpu(thread);
    
    uint64_t flags = spinlock_acquire_irqsave(&rq_locks[target]);
    
    struct cpu_local_data* target_cld = all_cpu_data[target];
    if (!target_cld || !target_cld->scheduler_ready) {
        spinlock_release_irqrestore(&rq_locks[target], flags);
        target = 0;
        flags = spinlock_acquire_irqsave(&rq_locks[0]);
        target_cld = all_cpu_data[0];
    }
    
    thread->assigned_cpu = target;
    struct run_queue* rq = &target_cld->rq;
    
    // Normalize vruntime across CPUs if migrating
    struct cpu_local_data* self = get_cpu_local();
    if (self && target_cld && target_cld->cpu_id != self->cpu_id && thread->sched_class == SCHED_CLASS_NORMAL) {
        uint64_t src_min = self->rq.local_min_vruntime;
        uint64_t dst_min = target_cld->rq.local_min_vruntime;
        if (thread->vruntime >= src_min) {
            thread->vruntime = dst_min + (thread->vruntime - src_min);
        } else {
            thread->vruntime = dst_min;
        }
    }
    
    if (thread->sched_class == SCHED_CLASS_NORMAL) {
        rq_enqueue_normal(rq, thread);
    } else {
        rq_enqueue_background(rq, thread);
    }
    
    spinlock_release_irqrestore(&rq_locks[target], flags);
    
    // Wake target CPU if needed (send reschedule IPI if target != self)
    if (self && target_cld && target_cld->cpu_id != self->cpu_id) {
        if (!__atomic_load_n(&target_cld->needs_resched, __ATOMIC_ACQUIRE)) {
            __atomic_store_n(&target_cld->needs_resched, 1, __ATOMIC_RELEASE);
            extern void lapic_send_ipi(uint32_t target_lapic_id, uint8_t vector);
            lapic_send_ipi(target_cld->lapic_id, RESCHED_IPI_VECTOR);
        }
    }
}

// ============================================================
// Thread Migration: Explicitly migrates a thread to target_cpu
// Handles both RUNNABLE (queued) and RUNNING (active) threads.
// Uses deadlock-safe lock ordering (min ID, then max ID).
// ============================================================

bool scheduler_migrate_thread(thread_t* thread, uint32_t target_cpu) {
    if (!thread || target_cpu >= MAX_CPUS) return false;
    
    // Check affinity
    if ((thread->cpu_affinity & (1ULL << target_cpu)) == 0) return false;
    
    if (target_cpu >= online_cpu_count) return false;
    struct cpu_local_data* dst_cld = all_cpu_data[target_cpu];
    if (!dst_cld || !dst_cld->scheduler_ready) return false;
    
    uint32_t src_cpu = thread->assigned_cpu;
    if (src_cpu == target_cpu) return true; // Already there
    
    // CASE 1: Thread is currently RUNNING on src_cpu
    if (thread->state == THREAD_STATE_RUNNING) {
        thread->assigned_cpu = target_cpu;
        struct cpu_local_data* src_cld = (src_cpu < MAX_CPUS) ? all_cpu_data[src_cpu] : NULL;
        if (src_cld) {
            __atomic_store_n(&src_cld->needs_resched, 1, __ATOMIC_RELEASE);
            struct cpu_local_data* self = get_cpu_local();
            if (self && self->cpu_id != src_cpu) {
                extern void lapic_send_ipi(uint32_t target_lapic_id, uint8_t vector);
                lapic_send_ipi(src_cld->lapic_id, RESCHED_IPI_VECTOR);
            }
        }
        return true;
    }
    
    // CASE 2: Thread is RUNNABLE in src_cpu's runqueue
    if (thread->state != THREAD_STATE_RUNNABLE) return false;
    
    // Lock in strictly ascending CPU ID order to prevent AB-BA deadlock
    uint32_t first = (src_cpu < target_cpu) ? src_cpu : target_cpu;
    uint32_t second = (src_cpu < target_cpu) ? target_cpu : src_cpu;
    
    uint64_t flags = spinlock_acquire_irqsave(&rq_locks[first]);
    spinlock_acquire(&rq_locks[second]);
    
    // Re-verify under lock: thread still RUNNABLE and still on src_cpu
    if (thread->state != THREAD_STATE_RUNNABLE || thread->assigned_cpu != src_cpu) {
        spinlock_release(&rq_locks[second]);
        spinlock_release_irqrestore(&rq_locks[first], flags);
        return false;
    }
    
    struct cpu_local_data* src_cld = all_cpu_data[src_cpu];
    if (!src_cld) {
        spinlock_release(&rq_locks[second]);
        spinlock_release_irqrestore(&rq_locks[first], flags);
        return false;
    }
    
    // Remove from src_cpu's runqueue
    bool found = false;
    if (thread->sched_class == SCHED_CLASS_NORMAL) {
        thread_t* prev = NULL;
        thread_t* curr = src_cld->rq.normal_head;
        while (curr) {
            if (curr == thread) {
                if (prev) prev->next_runnable = curr->next_runnable;
                else src_cld->rq.normal_head = curr->next_runnable;
                found = true;
                break;
            }
            prev = curr;
            curr = curr->next_runnable;
        }
        if (found) {
            src_cld->rq.normal_count--;
            uint64_t w = thread->weight;
            if (w < SCHED_WEIGHT_MIN) w = SCHED_WEIGHT_MIN;
            if (w > SCHED_WEIGHT_MAX) w = SCHED_WEIGHT_MAX;
            if (src_cld->rq.normal_weight_sum >= w) src_cld->rq.normal_weight_sum -= w;
            else src_cld->rq.normal_weight_sum = 0;
        }
    } else {
        thread_t* prev = NULL;
        thread_t* curr = src_cld->rq.bg_head;
        while (curr) {
            if (curr == thread) {
                if (prev) prev->next_runnable = curr->next_runnable;
                else src_cld->rq.bg_head = curr->next_runnable;
                if (src_cld->rq.bg_tail == curr) src_cld->rq.bg_tail = prev;
                found = true;
                break;
            }
            prev = curr;
            curr = curr->next_runnable;
        }
    }
    
    if (!found) {
        spinlock_release(&rq_locks[second]);
        spinlock_release_irqrestore(&rq_locks[first], flags);
        return false;
    }
    
    // Normalize vruntime between source and destination epochs
    if (thread->sched_class == SCHED_CLASS_NORMAL) {
        uint64_t src_min = src_cld->rq.local_min_vruntime;
        uint64_t dst_min = dst_cld->rq.local_min_vruntime;
        if (thread->vruntime >= src_min) {
            thread->vruntime = dst_min + (thread->vruntime - src_min);
        } else {
            thread->vruntime = dst_min;
        }
        
        uint64_t w = thread->weight;
        if (w < SCHED_WEIGHT_MIN) w = SCHED_WEIGHT_MIN;
        if (w > SCHED_WEIGHT_MAX) w = SCHED_WEIGHT_MAX;
        uint64_t latency_bonus = (2000000ULL * SCHED_WEIGHT_DEFAULT) / w;
        if (dst_min > latency_bonus && thread->vruntime < dst_min - latency_bonus) {
            thread->vruntime = dst_min - latency_bonus;
        }
    }
    
    // Insert into destination runqueue
    thread->assigned_cpu = target_cpu;
    thread->next_runnable = NULL;
    if (thread->sched_class == SCHED_CLASS_NORMAL) {
        rq_enqueue_normal(&dst_cld->rq, thread);
    } else {
        rq_enqueue_background(&dst_cld->rq, thread);
    }
    
    spinlock_release(&rq_locks[second]);
    spinlock_release_irqrestore(&rq_locks[first], flags);
    
    // Send reschedule IPI if target CPU is not current CPU
    struct cpu_local_data* self = get_cpu_local();
    if (self && target_cpu != self->cpu_id) {
        if (!__atomic_load_n(&dst_cld->needs_resched, __ATOMIC_ACQUIRE)) {
            __atomic_store_n(&dst_cld->needs_resched, 1, __ATOMIC_RELEASE);
            extern void lapic_send_ipi(uint32_t target_lapic_id, uint8_t vector);
            lapic_send_ipi(dst_cld->lapic_id, RESCHED_IPI_VECTOR);
        }
    }
    
    return true;
}

// ============================================================
// Work Stealing: Pull a runnable thread from the busiest CPU
// Called with interrupts disabled on local CPU.
// Respects affinity and preserves lock ordering.
// ============================================================

static thread_t* try_steal_work(uint32_t local_cpu) {
    uint32_t busiest_cpu = (uint32_t)-1;
    uint32_t busiest_count = 1; // Only steal if source has >= 2 runnable
    
    for (uint32_t i = 0; i < online_cpu_count && i < MAX_CPUS; i++) {
        if (i == local_cpu) continue;
        struct cpu_local_data* remote = all_cpu_data[i];
        if (!remote || !remote->scheduler_ready) continue;
        
        uint32_t count = remote->rq.normal_count;
        if (count > busiest_count) {
            busiest_count = count;
            busiest_cpu = i;
        }
    }
    
    if (busiest_cpu == (uint32_t)-1) return NULL;
    
    // Acquire locks in CPU index order to prevent AB-BA deadlock
    uint32_t first = (local_cpu < busiest_cpu) ? local_cpu : busiest_cpu;
    uint32_t second = (local_cpu < busiest_cpu) ? busiest_cpu : local_cpu;
    
    uint64_t flags1 = spinlock_acquire_irqsave(&rq_locks[first]);
    spinlock_acquire(&rq_locks[second]);
    
    struct cpu_local_data* src = all_cpu_data[busiest_cpu];
    struct cpu_local_data* dst = all_cpu_data[local_cpu];
    
    thread_t* stolen = NULL;
    
    if (src && src->rq.normal_count >= 2) {
        // Find a candidate from tail toward head whose affinity permits local_cpu
        thread_t* prev = NULL;
        thread_t* curr = src->rq.normal_head;
        thread_t* cand_prev = NULL;
        thread_t* cand = NULL;
        
        while (curr) {
            if ((curr->cpu_affinity & (1ULL << local_cpu)) != 0) {
                cand_prev = prev;
                cand = curr;
            }
            prev = curr;
            curr = curr->next_runnable;
        }
        
        if (cand) {
            if (cand_prev) cand_prev->next_runnable = cand->next_runnable;
            else src->rq.normal_head = cand->next_runnable;
            
            src->rq.normal_count--;
            uint64_t w = cand->weight;
            if (w < SCHED_WEIGHT_MIN) w = SCHED_WEIGHT_MIN;
            if (w > SCHED_WEIGHT_MAX) w = SCHED_WEIGHT_MAX;
            if (src->rq.normal_weight_sum >= w) src->rq.normal_weight_sum -= w;
            else src->rq.normal_weight_sum = 0;
            
            // Normalize vruntime from source epoch to destination epoch
            uint64_t src_min = src->rq.local_min_vruntime;
            uint64_t dst_min = dst->rq.local_min_vruntime;
            
            if (cand->vruntime >= src_min) {
                cand->vruntime = dst_min + (cand->vruntime - src_min);
            } else {
                cand->vruntime = dst_min;
            }
            
            uint64_t latency_bonus = (2000000ULL * SCHED_WEIGHT_DEFAULT) / w;
            if (dst_min > latency_bonus && cand->vruntime < dst_min - latency_bonus) {
                cand->vruntime = dst_min - latency_bonus;
            }
            
            cand->next_runnable = NULL;
            cand->assigned_cpu = local_cpu;
            stolen = cand;
            
            // Insert into destination runqueue
            rq_enqueue_normal(&dst->rq, stolen);
        }
    }
    
    spinlock_release(&rq_locks[second]);
    spinlock_release_irqrestore(&rq_locks[first], flags1);
    
    return stolen;
}

// ============================================================
// Core Scheduler Entry Point
// ============================================================

extern void thread_switch(thread_t* prev, thread_t* next);

void scheduler_yield(bool is_tick) {
    struct cpu_local_data* cld = get_cpu_local();
    if (!cld) return;
    uint32_t cpu_id = cld->cpu_id;
    
    uint64_t flags = spinlock_acquire_irqsave(&rq_locks[cpu_id]);
    
    // Clear reschedule flag
    __atomic_store_n(&cld->needs_resched, 0, __ATOMIC_RELEASE);
    
    thread_t* current = cld->current_thread;
    thread_t* dead_list = NULL;
    uint64_t now = read_tsc();
    struct run_queue* rq = &cld->rq;
    
    // Account runtime for current thread
    if (current && current->state == THREAD_STATE_RUNNING) {
        uint64_t runtime_delta = 0;
        if (current->exec_start != 0 && now > current->exec_start) {
            runtime_delta = now - current->exec_start;
        } else {
            runtime_delta = 1000;
        }
        current->runtime_total += runtime_delta;
        current->exec_start = now;
        
        if (is_tick) {
            current->ticks++;
        } else {
            current->yields++;
        }
        
        if (current->sched_class == SCHED_CLASS_NORMAL) {
            uint64_t w = current->weight;
            if (w < SCHED_WEIGHT_MIN) w = SCHED_WEIGHT_MIN;
            if (w > SCHED_WEIGHT_MAX) w = SCHED_WEIGHT_MAX;
            
            uint64_t vdelta = (runtime_delta * SCHED_WEIGHT_DEFAULT) / w;
            if (vdelta == 0) vdelta = 1;
            current->vruntime += vdelta;
        }
    }
    
    // Process dead threads from normal queue
    while (rq->normal_head && rq->normal_head->state == THREAD_STATE_DEAD) {
        thread_t* dead = rq->normal_head;
        rq->normal_head = dead->next_runnable;
        rq->normal_count--;
        dead->next_runnable = dead_list;
        dead_list = dead;
    }
    
    // Process dead threads from background queue
    while (rq->bg_head && rq->bg_head->state == THREAD_STATE_DEAD) {
        thread_t* dead = rq->bg_head;
        rq->bg_head = dead->next_runnable;
        if (!rq->bg_head) rq->bg_tail = NULL;
        dead->next_runnable = dead_list;
        dead_list = dead;
    }
    
    // Update local_min_vruntime
    uint64_t vmin = (uint64_t)-1;
    if (current && current->state == THREAD_STATE_RUNNING && current->sched_class == SCHED_CLASS_NORMAL) {
        vmin = current->vruntime;
    }
    if (rq->normal_head && rq->normal_head->vruntime < vmin) {
        vmin = rq->normal_head->vruntime;
    }
    if (vmin != (uint64_t)-1 && vmin > rq->local_min_vruntime) {
        rq->local_min_vruntime = vmin;
    }
    
    // Check if current thread must migrate away from this CPU
    bool must_migrate = false;
    if (current && current->state == THREAD_STATE_RUNNING) {
        if ((current->cpu_affinity & (1ULL << cpu_id)) == 0 ||
            (current->assigned_cpu < MAX_CPUS && current->assigned_cpu != cpu_id)) {
            must_migrate = true;
        }
    }
    
    // Decide preemption
    thread_t* next = NULL;
    bool preempt = false;
    
    if (!current || current->state != THREAD_STATE_RUNNING) {
        preempt = true;
    } else if (must_migrate) {
        preempt = true;
    } else if (!is_tick) {
        preempt = true;  // Voluntary yield always preempts
    } else if (current->sched_class == SCHED_CLASS_BACKGROUND && rq->normal_head) {
        preempt = true;  // Normal preempts background
    } else if (current->sched_class == SCHED_CLASS_NORMAL) {
        if (rq->normal_head && current->vruntime > rq->normal_head->vruntime) {
            preempt = true;
        }
    } else if (current->sched_class == SCHED_CLASS_BACKGROUND) {
        if (rq->bg_head) {
            preempt = true;  // Round robin background
        }
    }
    
    if (preempt) {
        next = rq_dequeue_normal(rq);
        if (!next) next = rq_dequeue_background(rq);
    } else {
        next = current;
    }
    
    if (must_migrate && !next) {
        // Current must leave this CPU, but no other thread is runnable here.
        // Switch to graveyard stack, release lock, enqueue current on its target CPU, and idle!
        current->state = THREAD_STATE_RUNNABLE;
        cld->current_thread = NULL;
        cld->prev_thread = current;
        uint64_t graveyard_rsp = cld->graveyard_stack_top;
        
        spinlock_release(&rq_locks[cpu_id]);
        
        while (dead_list) {
            thread_t* d = dead_list;
            dead_list = d->next_runnable;
            kobject_release(&d->kobj);
        }
        
        extern void thread_idle_and_enqueue(uint64_t* old_rsp, uint64_t graveyard_rsp);
        thread_idle_and_enqueue(&current->rsp, graveyard_rsp);
        
        // When resumed on target CPU:
        spinlock_irq_restore(flags);
        return;
    }
    
    if (!next) {
        // Nothing runnable on this CPU
        if (current && current->state == THREAD_STATE_DEAD) {
            uint64_t graveyard_rsp = cld->graveyard_stack_top;
            extern void thread_reap_and_halt(thread_t* thread, uint64_t new_rsp);
            spinlock_release_irqrestore(&rq_locks[cpu_id], flags);
            
            while (dead_list) {
                thread_t* d = dead_list;
                dead_list = d->next_runnable;
                kobject_release(&d->kobj);
            }
            
            thread_reap_and_halt(current, graveyard_rsp);
        }
        spinlock_release_irqrestore(&rq_locks[cpu_id], flags);
        
        while (dead_list) {
            thread_t* d = dead_list;
            dead_list = d->next_runnable;
            kobject_release(&d->kobj);
        }
        return;
    }
    
    if (next == current && !must_migrate) {
        spinlock_release_irqrestore(&rq_locks[cpu_id], flags);
        while (dead_list) {
            thread_t* d = dead_list;
            dead_list = d->next_runnable;
            kobject_release(&d->kobj);
        }
        return;
    }
    
    next->next_runnable = NULL;
    next->state = THREAD_STATE_RUNNING;
    next->assigned_cpu = cpu_id;
    next->exec_start = read_tsc();
    
    if (current && current->state == THREAD_STATE_RUNNING) {
        current->state = THREAD_STATE_RUNNABLE;
        if (!must_migrate) {
            current->assigned_cpu = cpu_id;
        }
    }
    
    // Release rq_lock but KEEP INTERRUPTS DISABLED across the switch
    spinlock_release(&rq_locks[cpu_id]);
    
    // Release dead threads outside the rq_lock
    while (dead_list) {
        thread_t* d = dead_list;
        dead_list = d->next_runnable;
        kobject_release(&d->kobj);
    }
    
    thread_switch(current, next);
    
    // Resumed on this thread. Restore caller's original interrupt state.
    spinlock_irq_restore(flags);
}

// ============================================================
// Timer Interrupt Handler
// ============================================================

void timer_interrupt_handler(void* interrupt_frame) {
    (void)interrupt_frame;
    
    extern void lapic_send_eoi(void);
    lapic_send_eoi();
    
    struct cpu_local_data* cld = get_cpu_local();
    if (!cld || !cld->scheduler_ready) return;
    
    // If local queue is empty and we have no current work, try to steal
    if (!cld->current_thread && cld->rq.normal_count == 0) {
        try_steal_work(cld->cpu_id);
    }
    
    scheduler_yield(true);
    
    extern void thread_deferred_enqueue(void);
    thread_deferred_enqueue();
}

// ============================================================
// Reschedule IPI Handler (vector 34)
// ============================================================

void resched_ipi_handler(void) {
    extern void lapic_send_eoi(void);
    lapic_send_eoi();
    
    struct cpu_local_data* cld = get_cpu_local();
    if (!cld || !cld->scheduler_ready) return;
    
    // Reschedule IPI triggers an immediate scheduling evaluation
    scheduler_yield(true);
    
    extern void thread_deferred_enqueue(void);
    thread_deferred_enqueue();
}

// ============================================================
// Phase 48: Register CPU as scheduler-ready
// ============================================================

void scheduler_register_cpu(struct cpu_local_data* cld) {
    if (!cld) return;
    uint32_t cpu_id = cld->cpu_id;
    if (cpu_id >= MAX_CPUS) return;
    
    // Initialize per-CPU runqueue
    cld->rq.normal_head = NULL;
    cld->rq.normal_count = 0;
    cld->rq.normal_weight_sum = 0;
    cld->rq.bg_head = NULL;
    cld->rq.bg_tail = NULL;
    cld->rq.local_min_vruntime = 0;
    cld->needs_resched = 0;
    
    all_cpu_data[cpu_id] = cld;
    
    // Mark scheduler-ready AFTER all initialization
    __atomic_store_n(&cld->scheduler_ready, 1, __ATOMIC_RELEASE);
    
    // Increment online count
    __atomic_fetch_add(&online_cpu_count, 1, __ATOMIC_SEQ_CST);
}

// ============================================================
// Debug Dump (preserved for diagnostics)
// ============================================================

void debug_dump_runqueue(void) {
    extern void kernel_print(const char*);
    extern void print_hex(uint64_t);
    
    struct cpu_local_data* cld = get_cpu_local();
    if (!cld) return;
    uint32_t cpu_id = cld->cpu_id;
    
    uint64_t flags = spinlock_acquire_irqsave(&rq_locks[cpu_id]);
    struct run_queue* rq = &cld->rq;
    thread_t* curr = rq->normal_head;
    kernel_print("RQ[");
    print_hex(cpu_id);
    kernel_print("]: ");
    while (curr) {
        kernel_print("["); print_hex(curr->tid); kernel_print(":"); print_hex(curr->vruntime); kernel_print("] -> ");
        curr = curr->next_runnable;
    }
    kernel_print("NULL\n");
    spinlock_release_irqrestore(&rq_locks[cpu_id], flags);
}
