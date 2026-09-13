# Phase 45: Scheduling Contract - Understanding

## 1. Scope
Phase 45 defines the architectural **Scheduling Contract** for the Caelum operating system. This phase explicitly determines the rules, invariants, and guarantees that the future Caelum scheduler will provide to userspace threads, kernel threads, and the system at large.

Importantly, Phase 45 does **not** implement a scheduler. It defines the constraints that Phases 46 through 51 must adhere to when implementing preemption, run queues, scheduling classes, SMP balancing, and real-time extensions.

## 2. Current Execution / Thread Model
Currently, Caelum supports:
- Hardware threads mapped to logical processors (BSP/APs).
- `thread_t` structures (Phase 25) with states: `CREATED`, `RUNNING`, `DEAD`. (Wait, let me verify the exact names. Yes, `THREAD_STATE_CREATED`, `THREAD_STATE_RUNNING`, `THREAD_STATE_DEAD`).
- Context switching (`thread_switch` in Phase 26) which safely swaps RSP, CR3, and FPU states.
- System calls like `SYS_YIELD` (which currently does nothing) and `SYS_EXIT` (which marks the thread dead and halts on a graveyard stack).

There are currently **no run queues**, no automatic preemption, no scheduling classes, and no idle threads. A thread runs until it intentionally calls a testing context switch, or crashes.

## 3. What a Scheduling Contract Means
A scheduling contract answers the philosophical and practical questions of execution policy:
- **Fairness:** Does every normal thread get a turn?
- **Latency vs Throughput:** Does Caelum prioritize keeping the CPU hot with batch work, or keeping interactive tasks highly responsive?
- **Priorities & Real-Time:** Can an unprivileged process monopolize the CPU by declaring itself highest priority? What is the boundary between normal scheduling and real-time scheduling?
- **SMP & NUMA:** How does execution span across multiple CPUs? Can a thread run on two CPUs simultaneously? (No). Should the scheduler prefer memory locality? (Yes).
- **Starvation:** Is permanent starvation acceptable for low-priority tasks?

## 4. Invariants & Boundaries
Phase 45 must define these invariants clearly without implementing the timer-driven preemption (Phase 46), the actual scheduling classes (Phase 47), SMP load balancing (Phase 48), NUMA balancing (Phase 49), or Real-Time logic (Phase 50).

It must provide a measurable set of expectations that Phase 51 (Scheduler Benchmarking) can eventually validate.
