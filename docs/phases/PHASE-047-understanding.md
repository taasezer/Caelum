# Phase 47 Understanding: Scheduling Classes

## Exact Scope from PHASES.md
Phase 47 requires the investigation and implementation of fair scheduling, priority scheduling, and background scheduling. The exact Phase 47 scope excludes Phase 48 SMP scheduling (e.g. per-CPU runqueues, work stealing), Phase 49 NUMA scheduling, and Phase 50 real-time guarantees. The objective is to introduce the core **Scheduling Classes** policy framework and a robust proportional fair-share algorithm as the default.

## Inherited Mechanisms
- **Phase 45 Scheduling Contract**: Proportional fair-share is the default. Wakeup latency is prioritized. Thread states (CREATED, RUNNABLE, RUNNING, BLOCKED, DEAD) strictly govern lifecycle. Indefinite starvation within the normal class is forbidden.
- **Phase 46 Preemption Mechanism**: Timer-driven preemption (LAPIC), voluntary yielding, interrupts-disabled `irqsave` spinlocks for critical sections, and the critical `prev_thread` deferred enqueue fix that ensures exact-once thread state transitions during context switches.

## Current Minimal Policy
Currently, `scheduler.c` implements a minimal, unweighted FIFO (First-In, First-Out) queue. Threads are appended to the tail of the global run queue (`scheduler_enqueue`) and dequeued from the head (`scheduler_yield`, `scheduler_dequeue`).

## Schedulable-Entity Model
The `thread_t` remains the sole schedulable entity. We will extend `thread_t` with explicit scheduling metadata:
- `sched_class`: The scheduling class the thread belongs to (e.g., NORMAL, BACKGROUND).
- `priority`/`weight`: A measure of proportional share.
- `vruntime`: Virtual runtime for fair-share accounting.
- `sched_node`: For queue insertion (intrusive list or simple linked list depending on class).

## Policy: Priority/Weight and Fairness Semantics
Phase 47 will implement a Virtual Runtime (vruntime) based proportional fair-share algorithm for the NORMAL class.
- **Priority/Weight**: Each thread is assigned a static weight (e.g., a default weight of 1024, analogous to NICE 0). Higher weights accumulate vruntime slower, giving them more CPU time proportionally.
- **Fairness**: The thread with the minimum `vruntime` is selected to run next. This guarantees that all threads progress. A starvation threshold may be introduced if necessary, but vruntime naturally prevents starvation since waiting threads' vruntime remains static while the running thread's vruntime grows.
- **Starvation**: Strictly prevented in the NORMAL class. 
- **Wakeup Placement**: When a thread wakes up, its vruntime must be placed close to the current minimum vruntime to prevent it from receiving unbounded CPU time (gaming) while still affording it a latency boost.
- **New-Thread Placement**: Newly created threads inherit the current minimum vruntime (or parent's vruntime) to prevent gaming through rapid fork/thread creation.

## Class-Selection Rules
We will define an explicit order of scheduling classes. When picking the next thread to run, the scheduler queries classes in descending priority:
1. `SCHED_CLASS_NORMAL`: Proportional fair-share (Virtual Runtime).
2. `SCHED_CLASS_BACKGROUND`: Runs only if no NORMAL threads are RUNNABLE. Simple Round-Robin.
3. `SCHED_CLASS_IDLE`: Implicitly runs when nothing else is RUNNABLE (halts CPU).

## Accounting Required
- A global (or queue-level) `min_vruntime` must be tracked to normalize new and waking threads.
- `thread->vruntime` must be updated on each timer tick. The increment is scaled inversely by the thread's weight.

## Security Implications
- Priority Manipulation: We will restrict priority/weight changes. For now, it will be an internal kernel API, but any future syscall exposure will require explicit capability checking to prevent a process from elevating itself to a monopolistic weight.
- Denial of Service: Ensuring O(N) or O(log N) enqueue/dequeue, and avoiding unbounded loops inside the scheduler.

## Interaction with Lifecycle
- `yield`: The thread yields the CPU. Its vruntime is not reset, so it retains its fairness position, preventing yield gaming.
- `block`: The thread leaves the runqueue. Its vruntime freezes.
- `wakeup`: The thread rejoins the runqueue. Its vruntime is normalized to `max(thread->vruntime, min_vruntime - latency_bonus)`.
- `exit`: The DEAD thread is cleanly detached and destroyed during deferred enqueue without leaking.

## Deferred Boundaries
- **Phase 48 (SMP)**: We retain the global `run_queue_lock` for now. We will structure the class data such that it can easily be cloned per-CPU in Phase 48.
- **Phase 49 (NUMA)**: Ignored.
- **Phase 50 (RT)**: Real-time classes (FIFO/RR) are deferred, but the class structure naturally accommodates their future introduction.
- **Phase 51 (Benchmarking)**: We focus on correctness, not raw performance tuning. A simple sorted linked list for the NORMAL class vruntime queue may suffice for Phase 47's correctness proofs before moving to a Red-Black tree in Phase 51.
