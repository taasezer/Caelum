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
    
    // Normalize vruntime for waking/new threads (one-tick latency bonus floor)
    uint64_t w = thread->weight;
    if (w < SCHED_WEIGHT_MIN) w = SCHED_WEIGHT_MIN;
    if (w > SCHED_WEIGHT_MAX) w = SCHED_WEIGHT_MAX;
    
    uint64_t latency_bonus = (2000000ULL * SCHED_WEIGHT_DEFAULT) / w;
    uint64_t floor_vruntime = (rq->local_min_vruntime > latency_bonus) ? (rq->local_min_vruntime - latency_bonus) : 0;
    if (thread->vruntime < floor_vruntime) {
        thread->vruntime = floor_vruntime;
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
// Per-CPU Vruntime Clock & Cross-CPU Migration Normalization
// ============================================================

// Flush in-flight execution for a CPU's currently running thread and update local_min_vruntime.
// Caller MUST hold rq_locks[cld->cpu_id].
static void rq_update_clock_locked(struct cpu_local_data* cld, uint64_t now, bool current_leaving) {
    if (!cld) return;
    struct run_queue* rq = &cld->rq;
    thread_t* curr = cld->current_thread;
    uint64_t vdelta = 0;

    if (curr && curr->state == THREAD_STATE_RUNNING) {
        uint64_t runtime_delta = 0;
        if (curr->exec_start != 0 && now > curr->exec_start) {
            runtime_delta = now - curr->exec_start;
        } else {
            runtime_delta = 1000;
        }
        curr->runtime_total += runtime_delta;
        curr->exec_start = now;

        if (curr->sched_class == SCHED_CLASS_NORMAL) {
            uint64_t w = curr->weight;
            if (w < SCHED_WEIGHT_MIN) w = SCHED_WEIGHT_MIN;
            if (w > SCHED_WEIGHT_MAX) w = SCHED_WEIGHT_MAX;

            vdelta = (runtime_delta * SCHED_WEIGHT_DEFAULT) / w;
            if (vdelta == 0) vdelta = 1;
            curr->vruntime += vdelta;
        }
    }

    if (rq->normal_head) {
        uint64_t vmin = rq->normal_head->vruntime;
        if (curr && curr->state == THREAD_STATE_RUNNING &&
            curr->sched_class == SCHED_CLASS_NORMAL && !current_leaving) {
            if (curr->vruntime < vmin) {
                vmin = curr->vruntime;
            }
        }
        if (vmin > rq->local_min_vruntime) {
            rq->local_min_vruntime = vmin;
        }
    } else if (curr && curr->state == THREAD_STATE_RUNNING &&
               curr->sched_class == SCHED_CLASS_NORMAL) {
        // Sole normal thread on this CPU: advance local_min_vruntime by vdelta
        // so the CPU epoch progresses with real execution without collapsing
        // any pre-existing scheduling debt (curr->vruntime - rq->local_min_vruntime).
        if (rq->local_min_vruntime + vdelta <= curr->vruntime) {
            rq->local_min_vruntime += vdelta;
        } else {
            rq->local_min_vruntime = curr->vruntime;
        }
    }
}

// Re-anchor a migrating NORMAL thread's vruntime from source epoch (src_min)
// to destination CPU's epoch (dst_cld->rq.local_min_vruntime) while preserving
// accumulated scheduling debt and clamping credit to one-tick latency_bonus.
// Caller MUST hold rq_locks[dst_cld->cpu_id].
static void normalize_migrated_vruntime(uint64_t src_min, struct cpu_local_data* dst_cld, thread_t* thread) {
    if (!dst_cld || !thread || thread->sched_class != SCHED_CLASS_NORMAL) return;

    // Flush any in-flight execution on destination CPU so dst_min is current
    rq_update_clock_locked(dst_cld, read_tsc(), false);

    // If destination CPU has no active NORMAL threads, synchronize its stale baseline up to src_min
    bool dst_normal_idle = (dst_cld->rq.normal_count == 0) &&
                           (!dst_cld->current_thread ||
                            dst_cld->current_thread->state != THREAD_STATE_RUNNING ||
                            dst_cld->current_thread->sched_class != SCHED_CLASS_NORMAL);
    if (dst_normal_idle && dst_cld->rq.local_min_vruntime < src_min) {
        dst_cld->rq.local_min_vruntime = src_min;
    }

    uint64_t dst_min = dst_cld->rq.local_min_vruntime;
    int64_t delta = (int64_t)(thread->vruntime - src_min);

    uint64_t reanchored;
    if (delta >= 0) {
        reanchored = dst_min + (uint64_t)delta;
    } else {
        uint64_t credit = (uint64_t)(-delta);
        reanchored = (dst_min > credit) ? (dst_min - credit) : 0;
    }

    uint64_t w = thread->weight;
    if (w < SCHED_WEIGHT_MIN) w = SCHED_WEIGHT_MIN;
    if (w > SCHED_WEIGHT_MAX) w = SCHED_WEIGHT_MAX;
    uint64_t latency_bonus = (2000000ULL * SCHED_WEIGHT_DEFAULT) / w;
    uint64_t floor_vruntime = (dst_min > latency_bonus) ? (dst_min - latency_bonus) : 0;

    if (reanchored < floor_vruntime) {
        reanchored = floor_vruntime;
    }

    thread->vruntime = reanchored;
}

// ============================================================
// Global Min Vruntime (across active online CPUs)
// ============================================================

uint64_t scheduler_get_min_vruntime(void) {
    uint64_t global_min = (uint64_t)-1;
    uint64_t max_seen = 0;
    uint32_t count = __atomic_load_n(&online_cpu_count, __ATOMIC_ACQUIRE);
    for (uint32_t i = 0; i < count && i < MAX_CPUS; i++) {
        if (all_cpu_data[i] && __atomic_load_n(&all_cpu_data[i]->scheduler_ready, __ATOMIC_ACQUIRE)) {
            uint64_t flags = spinlock_acquire_irqsave(&rq_locks[i]);
            struct cpu_local_data* cld = all_cpu_data[i];
            uint64_t v = cld->rq.local_min_vruntime;
            bool active = (cld->rq.normal_count > 0) ||
                          (cld->current_thread && cld->current_thread->state == THREAD_STATE_RUNNING &&
                           cld->current_thread->sched_class == SCHED_CLASS_NORMAL);
            spinlock_release_irqrestore(&rq_locks[i], flags);
            if (v > max_seen) max_seen = v;
            if (active && v < global_min) global_min = v;
        }
    }
    return (global_min == (uint64_t)-1) ? max_seen : global_min;
}

// ============================================================
// CPU Placement: Find best CPU respecting CPU affinity
// ============================================================

static uint32_t find_target_cpu(thread_t* thread) {
    struct cpu_local_data* local = get_cpu_local();
    uint32_t local_id = local ? local->cpu_id : 0;
    uint64_t affinity = thread ? __atomic_load_n(&thread->cpu_affinity, __ATOMIC_ACQUIRE) : ~0ULL;
    if (affinity == 0) affinity = ~0ULL;
    uint32_t count_cpus = __atomic_load_n(&online_cpu_count, __ATOMIC_ACQUIRE);
    
    // If thread has an explicitly assigned CPU and that CPU is allowed by affinity:
    uint32_t assigned = thread ? __atomic_load_n(&thread->assigned_cpu, __ATOMIC_ACQUIRE) : (uint32_t)-1;
    if (thread && assigned < count_cpus && assigned < MAX_CPUS && (affinity & (1ULL << assigned)) != 0) {
        struct cpu_local_data* assigned_cld = all_cpu_data[assigned];
        if (assigned_cld && __atomic_load_n(&assigned_cld->scheduler_ready, __ATOMIC_ACQUIRE)) {
            return assigned;
        }
    }
    
    uint32_t best_cpu = (uint32_t)-1;
    uint32_t best_count = (uint32_t)-1;
    
    for (uint32_t i = 0; i < count_cpus && i < MAX_CPUS; i++) {
        if ((affinity & (1ULL << i)) == 0) continue; // Respect affinity
        struct cpu_local_data* cld = all_cpu_data[i];
        if (!cld || !__atomic_load_n(&cld->scheduler_ready, __ATOMIC_ACQUIRE)) continue;
        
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
    for (uint32_t i = 0; i < count_cpus && i < MAX_CPUS; i++) {
        if ((affinity & (1ULL << i)) != 0 && all_cpu_data[i] &&
            __atomic_load_n(&all_cpu_data[i]->scheduler_ready, __ATOMIC_ACQUIRE)) {
            return i;
        }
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

    uint32_t prev_cpu = __atomic_load_n(&thread->assigned_cpu, __ATOMIC_ACQUIRE);
    struct cpu_local_data* self = get_cpu_local();

    thread->state = THREAD_STATE_RUNNABLE;
    thread->next_runnable = NULL;
    
    uint32_t target = find_target_cpu(thread);
    uint64_t flags = spinlock_acquire_irqsave(&rq_locks[target]);
    
    // Re-verify target readiness and affinity under lock in case affinity changed concurrently
    uint64_t affinity = __atomic_load_n(&thread->cpu_affinity, __ATOMIC_ACQUIRE);
    struct cpu_local_data* target_cld = all_cpu_data[target];
    if (!target_cld || !target_cld->scheduler_ready || (affinity & (1ULL << target)) == 0) {
        spinlock_release_irqrestore(&rq_locks[target], flags);
        target = find_target_cpu(thread);
        flags = spinlock_acquire_irqsave(&rq_locks[target]);
        target_cld = all_cpu_data[target];
        if (!target_cld || !target_cld->scheduler_ready) {
            spinlock_release_irqrestore(&rq_locks[target], flags);
            target = 0;
            flags = spinlock_acquire_irqsave(&rq_locks[0]);
            target_cld = all_cpu_data[0];
        }
    }
    
    struct run_queue* rq = &target_cld->rq;
    
    // Normalize vruntime across CPUs if migrating or newly placed
    if (thread->sched_class == SCHED_CLASS_NORMAL) {
        if (prev_cpu == (uint32_t)-1) {
            // Newly created thread being placed on target_cld for the first time
            rq_update_clock_locked(target_cld, read_tsc(), false);
            bool dst_normal_idle = (target_cld->rq.normal_count == 0) &&
                                   (!target_cld->current_thread ||
                                    target_cld->current_thread->state != THREAD_STATE_RUNNING ||
                                    target_cld->current_thread->sched_class != SCHED_CLASS_NORMAL);
            if (dst_normal_idle && self && target_cld->rq.local_min_vruntime < self->rq.local_min_vruntime) {
                target_cld->rq.local_min_vruntime = self->rq.local_min_vruntime;
            }
            if (thread->vruntime < target_cld->rq.local_min_vruntime) {
                thread->vruntime = target_cld->rq.local_min_vruntime;
            }
        } else {
            uint32_t src_cpu = (prev_cpu != target && prev_cpu < MAX_CPUS)
                               ? prev_cpu
                               : (self ? self->cpu_id : target);
            if (src_cpu != target && src_cpu < MAX_CPUS && all_cpu_data[src_cpu]) {
                uint64_t src_min = __atomic_load_n(&all_cpu_data[src_cpu]->rq.local_min_vruntime, __ATOMIC_ACQUIRE);
                normalize_migrated_vruntime(src_min, target_cld, thread);
            }
        }
    }
    
    __atomic_store_n(&thread->assigned_cpu, target, __ATOMIC_RELEASE);
    
    if (thread->sched_class == SCHED_CLASS_NORMAL) {
        rq_enqueue_normal(rq, thread);
    } else {
        rq_enqueue_background(rq, thread);
    }
    
    spinlock_release_irqrestore(&rq_locks[target], flags);
    
    // Wake target CPU if needed (coalesced reschedule IPI if target != self)
    if (self && target_cld && target_cld->cpu_id != self->cpu_id) {
        if (__atomic_exchange_n(&target_cld->needs_resched, 1, __ATOMIC_ACQ_REL) == 0) {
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
    
    uint32_t count_cpus = __atomic_load_n(&online_cpu_count, __ATOMIC_ACQUIRE);
    if (target_cpu >= count_cpus) return false;
    struct cpu_local_data* dst_cld = all_cpu_data[target_cpu];
    if (!dst_cld || !__atomic_load_n(&dst_cld->scheduler_ready, __ATOMIC_ACQUIRE)) return false;
    
    // Check affinity
    if ((__atomic_load_n(&thread->cpu_affinity, __ATOMIC_ACQUIRE) & (1ULL << target_cpu)) == 0) {
        return false;
    }
    
    uint32_t src_cpu = __atomic_load_n(&thread->assigned_cpu, __ATOMIC_ACQUIRE);
    if (src_cpu == target_cpu) return true; // Already there
    if (src_cpu >= count_cpus || src_cpu >= MAX_CPUS || !all_cpu_data[src_cpu]) return false;
    
    // Lock in strictly ascending CPU ID order to prevent AB-BA deadlock
    uint32_t first = (src_cpu < target_cpu) ? src_cpu : target_cpu;
    uint32_t second = (src_cpu < target_cpu) ? target_cpu : src_cpu;
    
    uint64_t flags = spinlock_acquire_irqsave(&rq_locks[first]);
    spinlock_acquire(&rq_locks[second]);
    
    // Re-verify affinity and source CPU ownership under both locks
    if ((__atomic_load_n(&thread->cpu_affinity, __ATOMIC_ACQUIRE) & (1ULL << target_cpu)) == 0 ||
        thread->assigned_cpu != src_cpu) {
        spinlock_release(&rq_locks[second]);
        spinlock_release_irqrestore(&rq_locks[first], flags);
        return (thread->assigned_cpu == target_cpu);
    }
    
    struct cpu_local_data* src_cld = all_cpu_data[src_cpu];
    
    // CASE 1: Thread is currently RUNNING on src_cpu
    if (thread->state == THREAD_STATE_RUNNING && src_cld->current_thread == thread) {
        __atomic_store_n(&thread->assigned_cpu, target_cpu, __ATOMIC_RELEASE);
        __atomic_store_n(&src_cld->needs_resched, 1, __ATOMIC_RELEASE);
        
        spinlock_release(&rq_locks[second]);
        spinlock_release_irqrestore(&rq_locks[first], flags);
        
        struct cpu_local_data* self = get_cpu_local();
        if (self && self->cpu_id == src_cpu && self->current_thread == thread) {
            extern void scheduler_yield(bool is_tick);
            scheduler_yield(false);
        } else if (self && self->cpu_id != src_cpu) {
            extern void lapic_send_ipi(uint32_t target_lapic_id, uint8_t vector);
            lapic_send_ipi(src_cld->lapic_id, RESCHED_IPI_VECTOR);
        }
        return true;
    }
    
    // CASE 2: Thread is RUNNABLE in src_cpu's runqueue
    if (thread->state != THREAD_STATE_RUNNABLE) {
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
    
    // Flush source clock and normalize vruntime between source and destination epochs
    if (thread->sched_class == SCHED_CLASS_NORMAL) {
        rq_update_clock_locked(src_cld, read_tsc(), false);
        normalize_migrated_vruntime(src_cld->rq.local_min_vruntime, dst_cld, thread);
    }
    
    // Insert into destination runqueue
    __atomic_store_n(&thread->assigned_cpu, target_cpu, __ATOMIC_RELEASE);
    thread->next_runnable = NULL;
    if (thread->sched_class == SCHED_CLASS_NORMAL) {
        rq_enqueue_normal(&dst_cld->rq, thread);
    } else {
        rq_enqueue_background(&dst_cld->rq, thread);
    }
    
    spinlock_release(&rq_locks[second]);
    spinlock_release_irqrestore(&rq_locks[first], flags);
    
    // Send coalesced reschedule IPI if target CPU is not current CPU
    struct cpu_local_data* self = get_cpu_local();
    if (self && target_cpu != self->cpu_id) {
        if (__atomic_exchange_n(&dst_cld->needs_resched, 1, __ATOMIC_ACQ_REL) == 0) {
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
    uint32_t count_cpus = __atomic_load_n(&online_cpu_count, __ATOMIC_ACQUIRE);
    
    for (uint32_t i = 0; i < count_cpus && i < MAX_CPUS; i++) {
        if (i == local_cpu) continue;
        struct cpu_local_data* remote = all_cpu_data[i];
        if (!remote || !__atomic_load_n(&remote->scheduler_ready, __ATOMIC_ACQUIRE)) continue;
        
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
    
    if (src && dst && src->rq.normal_count >= 2) {
        // Find a RUNNABLE candidate from tail toward head whose affinity permits local_cpu
        thread_t* prev = NULL;
        thread_t* curr = src->rq.normal_head;
        thread_t* cand_prev = NULL;
        thread_t* cand = NULL;
        
        while (curr) {
            uint64_t aff = __atomic_load_n(&curr->cpu_affinity, __ATOMIC_ACQUIRE);
            if (curr->state == THREAD_STATE_RUNNABLE && (aff & (1ULL << local_cpu)) != 0) {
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
            
            // Flush source clock and normalize vruntime from source epoch to destination epoch
            rq_update_clock_locked(src, read_tsc(), false);
            normalize_migrated_vruntime(src->rq.local_min_vruntime, dst, cand);
            
            cand->next_runnable = NULL;
            __atomic_store_n(&cand->assigned_cpu, local_cpu, __ATOMIC_RELEASE);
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
    
    // Clear reschedule flag under rq_lock before inspecting runqueue
    __atomic_store_n(&cld->needs_resched, 0, __ATOMIC_SEQ_CST);
    
    thread_t* current = cld->current_thread;
    thread_t* dead_list = NULL;
    thread_t* migrate_list = NULL;
    uint64_t now = read_tsc();
    struct run_queue* rq = &cld->rq;
    
    // Check if current thread must migrate away from this CPU
    bool must_migrate = false;
    if (current && current->state == THREAD_STATE_RUNNING) {
        uint64_t cur_aff = __atomic_load_n(&current->cpu_affinity, __ATOMIC_ACQUIRE);
        uint32_t cur_assigned = __atomic_load_n(&current->assigned_cpu, __ATOMIC_ACQUIRE);
        if ((cur_aff & (1ULL << cpu_id)) == 0 ||
            (cur_assigned < MAX_CPUS && cur_assigned != cpu_id)) {
            must_migrate = true;
        }
    }
    
    // Account runtime and update local_min_vruntime
    if (current && current->state == THREAD_STATE_RUNNING) {
        if (is_tick) {
            current->ticks++;
        } else {
            current->yields++;
        }
    }
    rq_update_clock_locked(cld, now, must_migrate);
    
    // Process dead threads from normal queue
    while (rq->normal_head && rq->normal_head->state == THREAD_STATE_DEAD) {
        thread_t* dead = rq->normal_head;
        rq->normal_head = dead->next_runnable;
        rq->normal_count--;
        uint64_t w = dead->weight;
        if (w < SCHED_WEIGHT_MIN) w = SCHED_WEIGHT_MIN;
        if (w > SCHED_WEIGHT_MAX) w = SCHED_WEIGHT_MAX;
        if (rq->normal_weight_sum >= w) rq->normal_weight_sum -= w;
        else rq->normal_weight_sum = 0;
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
        while (1) {
            next = rq_dequeue_normal(rq);
            if (!next) next = rq_dequeue_background(rq);
            if (!next) break;
            if (next->state == THREAD_STATE_DEAD) {
                next->next_runnable = dead_list;
                dead_list = next;
                next = NULL;
                continue;
            }
            uint64_t next_aff = __atomic_load_n(&next->cpu_affinity, __ATOMIC_ACQUIRE);
            if ((next_aff & (1ULL << cpu_id)) == 0) {
                // Affinity changed while queued; defer re-enqueue to a valid CPU outside lock
                next->next_runnable = migrate_list;
                migrate_list = next;
                next = NULL;
                continue;
            }
            break;
        }
    } else {
        next = current;
    }
    
    if (must_migrate && !next) {
        // Current must leave this CPU, but no other thread is runnable here.
        // Save FPU state, switch to graveyard stack with IF=0, enqueue current on target CPU, and idle!
        current->state = THREAD_STATE_RUNNABLE;
        cld->current_thread = NULL;
        cld->prev_thread = current;
        uint64_t graveyard_rsp = cld->graveyard_stack_top;
        
        spinlock_release(&rq_locks[cpu_id]);
        
        while (migrate_list) {
            thread_t* m = migrate_list;
            migrate_list = m->next_runnable;
            m->next_runnable = NULL;
            scheduler_enqueue(m);
        }
        
        while (dead_list) {
            thread_t* d = dead_list;
            dead_list = d->next_runnable;
            kobject_release(&d->kobj);
        }
        
        __asm__ volatile ("fxsave %0" : "=m"(current->fpu_state));
        
        extern void thread_idle_and_enqueue(uint64_t* old_rsp, uint64_t graveyard_rsp);
        thread_idle_and_enqueue(&current->rsp, graveyard_rsp);
        
        // When resumed on destination CPU via arch_context_switch (with IF=0):
        // Handle the outgoing prev_thread on the destination CPU before restoring interrupts!
        extern void thread_deferred_enqueue(void);
        thread_deferred_enqueue();
        spinlock_irq_restore(flags);
        return;
    }
    
    if (!next) {
        // Nothing runnable on this CPU
        if (current && current->state == THREAD_STATE_DEAD) {
            cld->current_thread = NULL;
            cld->prev_thread = current;
            uint64_t graveyard_rsp = cld->graveyard_stack_top;
            spinlock_release(&rq_locks[cpu_id]);
            
            while (migrate_list) {
                thread_t* m = migrate_list;
                migrate_list = m->next_runnable;
                m->next_runnable = NULL;
                scheduler_enqueue(m);
            }
            
            while (dead_list) {
                thread_t* d = dead_list;
                dead_list = d->next_runnable;
                kobject_release(&d->kobj);
            }
            
            extern void thread_reap_and_halt(thread_t* thread, uint64_t new_rsp);
            thread_reap_and_halt(current, graveyard_rsp);
        }
        spinlock_release_irqrestore(&rq_locks[cpu_id], flags);
        
        while (migrate_list) {
            thread_t* m = migrate_list;
            migrate_list = m->next_runnable;
            m->next_runnable = NULL;
            scheduler_enqueue(m);
        }
        
        while (dead_list) {
            thread_t* d = dead_list;
            dead_list = d->next_runnable;
            kobject_release(&d->kobj);
        }
        return;
    }
    
    if (next == current && !must_migrate) {
        spinlock_release_irqrestore(&rq_locks[cpu_id], flags);
        while (migrate_list) {
            thread_t* m = migrate_list;
            migrate_list = m->next_runnable;
            m->next_runnable = NULL;
            scheduler_enqueue(m);
        }
        while (dead_list) {
            thread_t* d = dead_list;
            dead_list = d->next_runnable;
            kobject_release(&d->kobj);
        }
        return;
    }
    
    next->next_runnable = NULL;
    next->state = THREAD_STATE_RUNNING;
    __atomic_store_n(&next->assigned_cpu, cpu_id, __ATOMIC_RELEASE);
    next->exec_start = read_tsc();
    
    if (current && current->state == THREAD_STATE_RUNNING) {
        current->state = THREAD_STATE_RUNNABLE;
        if (!must_migrate) {
            __atomic_store_n(&current->assigned_cpu, cpu_id, __ATOMIC_RELEASE);
        }
    }
    
    // Release rq_lock but KEEP INTERRUPTS DISABLED across the switch
    spinlock_release(&rq_locks[cpu_id]);
    
    while (migrate_list) {
        thread_t* m = migrate_list;
        migrate_list = m->next_runnable;
        m->next_runnable = NULL;
        scheduler_enqueue(m);
    }
    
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
    if (!cld || !__atomic_load_n(&cld->scheduler_ready, __ATOMIC_ACQUIRE)) return;
    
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
    if (!cld || !__atomic_load_n(&cld->scheduler_ready, __ATOMIC_ACQUIRE)) return;
    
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
