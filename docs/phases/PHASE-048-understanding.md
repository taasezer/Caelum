# Phase 48 Understanding: SMP Scheduling

## 1. Exact Phase 48 Scope from PHASES.md

```
PHASE 48 — SMP Scheduling
Implement:
- per-CPU run queues
- CPU affinity
- migration
- load balancing
- work stealing
```

Phase 48 transforms Caelum from a single global runqueue scheduler into a true SMP scheduler with per-CPU runqueues, cross-CPU work distribution, and safe thread migration.

## 2. Inherited Architecture

### Phase 45 Scheduling Contract (ADR-0018)
- **Schedulable entity:** `thread_t`
- **States:** CREATED, RUNNABLE, RUNNING, BLOCKED, DEAD
- **SMP Single-Run invariant:** A thread MUST NEVER be RUNNING on multiple CPUs simultaneously
- **Context atomicity:** Full GPR/FPU/CR3 save before marking RUNNABLE/BLOCKED
- **Fairness:** Indefinite starvation forbidden in NORMAL class
- **Idle behavior:** HLT when no runnable threads exist; no busy-spin
- **Migration:** Allowed; must preserve correctness

### Phase 46 Preemption Architecture
- LAPIC timer (vector 32, periodic, 200K initial count) drives involuntary preemption
- `scheduler_yield(bool is_tick)` is the unified scheduling entry point
- Deferred enqueueing: `prev_thread` is set before switch; `thread_deferred_enqueue()` runs on new stack
- `thread_start_stub` calls `thread_deferred_enqueue()` then `sti` before entry
- Interrupt gate (0x8E00) guarantees IF=0 on timer entry
- `spinlock_acquire_irqsave` / `spinlock_irq_restore` bracket the scheduling critical section

### Phase 47 Scheduling Classes
- Two classes: SCHED_CLASS_NORMAL (proportional fair-share), SCHED_CLASS_BACKGROUND (scavenger)
- Exact vruntime formula: `Δvruntime = (Δruntime × 1024) / weight`
- `global_min_vruntime` tracks minimum across running + queued NORMAL threads
- New threads inherit `global_min_vruntime`
- Latency bonus: `(2,000,000 × 1024) / weight` capped at `global_min_vruntime`
- RFLAGS preserved via PUSHFQ/POPFQ in `arch_context_switch`; synthetic first-start RFLAGS = 0x0002 (IF=0)
- FXSAVE/FXRSTOR in `thread_switch`; CR3 switch only when process differs
- TSS.RSP0 updated to `next->kernel_stack_base + 8192`
- Dead thread cleanup via `dead_list` processed outside `run_queue_lock`

## 3. Current Runqueue Architecture (Pre-Phase 48)

**Global single runqueue:**
- `run_queue_lock` (ticket spinlock, irqsave) protects ALL scheduling state
- `normal_run_queue_head` — sorted linked list by vruntime (lowest first)
- `background_run_queue_head` / `background_run_queue_tail` — FIFO
- `global_min_vruntime` — single global baseline

ALL CPUs contend on this one lock for every timer tick, yield, enqueue, dequeue.

## 4. Current CPU-Local Architecture

```c
struct cpu_local_data {                      // Offset
    uint32_t cpu_id;                         //  0
    uint32_t lapic_id;                       //  4
    uint64_t stack_top;                      //  8
    struct thread* current_thread;           // 16
    struct thread* prev_thread;              // 24
    uint64_t scratch_rsp;                    // 32
    uint64_t graveyard_stack_top;            // 40
    uint32_t numa_node_id;                   // 48
    uint64_t fault_recovery_rip;            // 56 (+ padding for alignment)
    uint64_t gdt[7];                        // ...
    struct tss tss;                         // ...
};
```

Hard-coded assembly offsets in `syscall.S`:
- `gs:[16]` = `current_thread`
- `gs:[32]` = `scratch_rsp`

Hard-coded assembly offsets in `smp.S`:
- `[rsi + 8]` = `stack_top`

Hard-coded assembly offsets in `idt.S` (isr14):
- `gs:[56]` = `fault_recovery_rip`

**CRITICAL:** Any field reordering or insertion before these offsets will cause triple faults.

## 5. Current SMP Topology

- BSP + APs discovered via Limine SMP protocol
- `active_cpu_count` tracks total CPUs
- Each CPU has independently allocated `cpu_local_data` via `kmalloc`
- Each CPU has independently allocated 4096-byte graveyard stack via `pmm_alloc`
- APs initialize GDT, IDT, TSS, LAPIC, syscall MSRs, then `sti; hlt` in a loop
- APs currently do NO scheduling work — they idle forever

## 6. Current IPI Infrastructure

- `lapic_send_ipi(target_lapic_id, vector)` — sends fixed IPI to specific LAPIC ID
- Vector 253 — TLB shootdown IPI, with `isr253` handler and EOI
- Broadcast IPI via ICR shorthand used in `tlb_shootdown()`
- No reschedule IPI vector currently exists

## 7. Phase 48 Architecture: Per-CPU Runqueues

### 7.1 Runqueue Structure
Each CPU will own a per-CPU runqueue (`struct run_queue`) embedded in or pointed from `cpu_local_data`:
- `rq_lock` — per-CPU ticket spinlock (irqsave)
- `normal_head` — sorted vruntime linked list
- `normal_count` — count of NORMAL runnable threads
- `normal_weight_sum` — sum of weights of NORMAL runnable threads
- `bg_head` / `bg_tail` — BACKGROUND FIFO
- `local_min_vruntime` — per-CPU vruntime baseline
- `needs_resched` — reschedule-pending flag

### 7.2 cpu_local_data Changes
New fields will be APPENDED AFTER all existing fields (before gdt/tss) to avoid offset corruption. A `_Static_assert` will verify total size against `KMALLOC_MAX_SIZE`.

### 7.3 Global State
- `struct run_queue* all_rqs[MAX_CPUS]` — array of per-CPU runqueue pointers, indexed by logical cpu_id
- `uint32_t online_cpu_count` — number of scheduler-ready CPUs
- `cpu_local_data* all_cpu_data[MAX_CPUS]` — for migration targeting

## 8. Ownership Invariants

| State | Owner |
|-------|-------|
| RUNNING | Exactly one CPU (cld->current_thread) |
| RUNNABLE | Exactly one per-CPU runqueue |
| BLOCKED | No runqueue |
| DEAD | No runqueue; pending cleanup |
| prev_thread | Outgoing CPU until deferred_enqueue completes |

A thread MUST NEVER:
- Be RUNNING on two CPUs simultaneously
- Exist in two runqueues
- Be RUNNING and queued
- Disappear during migration
- Be scheduled after DEAD
- Be scheduled while BLOCKED

## 9. Initial CPU Placement

When a new thread is created or enqueued without a specific CPU:
1. Check for idle CPUs (no current_thread or idle)
2. Among non-idle CPUs, pick the one with lowest `normal_count + 1` (lightest load)
3. Tie-break: current CPU (cache warmth)

No NUMA heuristics (Phase 49).

## 10. Load Metric

Simple: **runnable NORMAL thread count** per CPU.
- Lightest-loaded CPU has lowest `normal_count`
- No weight-sum balancing needed for Phase 48 correctness

## 11. Idle CPU Behavior

Currently: `sti; hlt` loop in `ap_main()`.
Phase 48: APs will call into the scheduler idle loop. When work arrives via remote enqueue, a reschedule IPI (vector 33) wakes the HLT.

## 12. Load Balancing / Work Stealing

Periodic timer-driven load balance:
- On each timer tick, after local scheduling, check if local CPU is idle AND other CPUs have excess work
- Pull one RUNNABLE thread from the busiest CPU's runqueue
- Lock ordering: always acquire lower-index CPU runqueue first to prevent AB-BA deadlock
- Migration threshold: source must have ≥2 runnable threads to donate

## 13. Migration Ownership Model

```
source rq_lock acquired
→ thread removed from source runqueue (source owns temporarily)
→ source rq_lock released
→ destination rq_lock acquired
→ thread inserted into destination runqueue
→ destination rq_lock released
```

Actually, to prevent the thread from being in limbo, we use double-lock with ordering:
```
lock(min(src, dst))
lock(max(src, dst))
→ remove from source
→ insert into destination
unlock(max(src, dst))
unlock(min(src, dst))
```

## 14. Vruntime Migration Semantics

When migrating a thread from CPU_A to CPU_B:
```
thread->vruntime = thread->vruntime - source->local_min_vruntime + dest->local_min_vruntime
```
This normalizes the thread's position relative to the destination's vruntime epoch.
Clamped to `max(result, dest->local_min_vruntime - latency_bonus)` to prevent unfair advantages.

## 15. Locking Architecture

- Each CPU's `rq_lock` is acquired with `spinlock_acquire_irqsave()` (interrupts disabled)
- Cross-CPU locking: always lock lower cpu_id first (stable deadlock-free ordering)
- Lock ordering: `rq_lock[i] < rq_lock[j]` where `i < j`
- No allocation, printing, sleeping, or page faulting while holding rq_lock
- Timer ISR and reschedule IPI only touch local rq_lock

## 16. Reschedule IPI

- **Vector 34** — new reschedule IPI
- Handler: set `needs_resched = 1` on target CPU, send EOI
- Sender: after remote enqueue to an idle/busy CPU
- Coalescing: check `needs_resched` before sending; skip if already set
- The actual reschedule happens at the next scheduling point (timer tick or voluntary yield)

## 17. Deferred to Phase 49+

- NUMA-aware placement
- NUMA memory locality scoring
- NUMA migration heuristics
- Node-local load balancing
- Per-node runqueue domains

## 18. Deferred to Phase 50+

- RT FIFO / RT RR scheduling classes
- EDF / deadline scheduling
- Hard real-time guarantees
- CPU reservations

## 19. Security Considerations

- CPU affinity is kernel-internal only (no unprivileged syscall to pin threads)
- Migration cannot be gamed by userspace to reset vruntime
- Reschedule IPI rate is bounded by per-CPU coalescing flag
- Lock ordering prevents deadlock-based DoS
