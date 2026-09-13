# Phase 45: Scheduling Contract

## 1. Objective
The objective of Phase 45 is to define the definitive architectural **Scheduling Contract** for Caelum. This contract establishes the strict invariants, semantics, and conceptual guarantees that future scheduling implementations (Phases 46-51) must adhere to, preventing SMP races, starvation, and priority inversions.

## 2. Dependencies Inspected
- Reviewed `PHASES.md`, `REQUIREMENTS.md`, and `NON_GOALS.md`.
- Inspected existing thread execution behavior (`kernel/core/thread.c`, `kernel/arch/x86_64/smp.c`).
- Confirmed Phase 44 (Async I/O) dependencies correctly deferred wait/block logic to this contract.
- Verified that current execution is entirely non-preemptible, with no run queues and a `sys_yield` that acts merely as a test stub.

## 3. Schedulable Entity & States
- **Entity:** The `thread_t` is the fundamental schedulable entity.
- **Thread States:**
  - `CREATED`
  - `RUNNABLE` (Eligible for dispatch)
  - `RUNNING` (Executing on a CPU)
  - `BLOCKED` (Awaiting synchronization, IPC, or Async I/O; consumes 0 CPU)
  - `DEAD`

## 4. Alternatives Evaluated
- **Strict Round-Robin:** Rejected due to poor latency and lack of priority support.
- **MLFQ:** Rejected due to heuristic complexity and gameability.
- **Selected Contract:** **Extensible Scheduling Classes with Proportional Fair-Share default**. This accommodates normal workloads fairly, prioritizes interactive wakeups, and provides a framework for future Real-Time (RT) extensions.

## 5. Strict Invariants
- **SMP Single-Run:** A thread MUST NEVER be in the `RUNNING` state on multiple CPUs simultaneously.
- **Context Atomicity:** A CPU must fully save architectural state (GPRs, FPU, CR3) before transitioning a thread to `RUNNABLE` or `BLOCKED`.
- **Preemption Boundaries:** A context switch must never occur while the CPU is executing within a critical section (spinlocks held, IRQs disabled).

## 6. The Contract

### 6.1 Fairness & Starvation
- **Normal Class:** Indefinite starvation is strictly forbidden. All `RUNNABLE` threads will receive proportional CPU time.
- **Real-Time Class (Phase 50 boundary):** RT threads *are* permitted to starve normal threads. Access to the RT class requires explicit capability authority to prevent unprivileged DoS attacks.

### 6.2 Latency vs Throughput
- **Latency Objective:** The scheduler will prioritize minimizing wakeup latency for newly `RUNNABLE` threads (e.g., after an I/O completion) to ensure system responsiveness.
- **Throughput Objective:** The scheduler will utilize a defined minimum time quantum to prevent context-switch thrashing among CPU-bound threads.

### 6.3 Priorities & Inversion
- Dynamic priorities are supported.
- **Priority Inversion Policy:** Future blocking synchronization primitives (mutexes) MUST implement **Priority Inheritance**. The scheduler contract guarantees that a low-priority thread holding a lock required by a high-priority thread will temporarily inherit the higher priority to resolve the inversion.

### 6.4 Deadlines & Real-Time (Phase 50 Boundary)
- Caelum currently offers **no hard real-time guarantees**.
- Soft deadlines and Hard RT guarantees are explicitly deferred to Phase 50, which will build upon the Extensible Scheduling Class architecture defined here.

### 6.5 Yield and Blocking Semantics
- **Yield:** `sys_yield` is a voluntary hint that transitions a thread from `RUNNING` to `RUNNABLE`. It does not cause starvation and does not guarantee that another thread will run if the yielding thread is the only one eligible.
- **Blocking / Wakeup:** A thread transitions to `BLOCKED` and is removed from the runnable population. Upon an event (e.g., Async I/O completion), it transitions back to `RUNNABLE`. 

### 6.6 Migration and NUMA Locality
- **Migration:** Threads are allowed to migrate across CPUs.
- **NUMA Principle:** The scheduler should optimize for CPU and NUMA memory locality to maximize cache performance, but architectural correctness must not depend on it.

### 6.7 Idle Behavior
- CPUs without `RUNNABLE` threads will transition to low-power idle states (e.g., `hlt`). Busy-spinning for generic idle work is forbidden.

## 7. Preemption Requirements (Phase 46 Boundary)
Phase 46 will implement a **fully preemptible kernel**. Threads executing kernel code (e.g., syscalls) can be preempted by timer interrupts, provided they are not inside explicitly marked critical sections. This contract guarantees low-latency dispatch for interactive workloads.

## 8. Security & DoS Considerations
- CPU-hog attacks are mitigated by mandatory time-slicing (preemption).
- Priority-abuse attacks are mitigated by gating RT and elevated priorities behind capability rights.
- Wakeup storm attacks are mitigated by fair-share virtual runtime accounting, ensuring abusive threads exhaust their allocation.

## 9. Performance Implications
This contract dictates that future implementations must carefully manage lock contention on run queues (e.g., utilizing per-CPU run queues rather than a global lock) and minimize the overhead of the context switch path. These metrics will be established and benchmarked in Phase 51.

## 10. Associated ADR
- `ADR-0018-scheduling-contract.md`

## 11. Verdict
**PASS**. The Scheduling Contract is rigorously defined. It establishes the architectural rules and invariants necessary to safely implement preemption, run queues, and SMP balancing in Phases 46-51 without reopening foundational questions.
