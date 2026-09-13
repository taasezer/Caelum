# ADR 0018: Scheduling Contract

## 1. Problem
Caelum requires a definitive scheduling contract before implementing preemption, run queues, and SMP balancing in Phases 46-51. The system must establish explicit invariants governing fairness, latency, SMP execution, and thread state transitions to ensure future implementations do not accidentally introduce starvation, security vulnerabilities, or architectural deadlocks.

## 2. Requirements
- Identify the schedulable entity.
- Define the state machine of execution.
- Establish the rules for fairness vs throughput vs latency.
- Define the strict invariants for SMP execution (e.g., a thread cannot run on two CPUs simultaneously).
- Set clear boundaries separating general scheduling from Real-Time (RT) scheduling (Phase 50).

## 3. Alternatives Evaluated (Policy Families)
1. **Strict Round-Robin:** Simple, but offers poor latency for I/O bound tasks and cannot easily accommodate priorities without degrading into an O(N) mess.
2. **Multi-Level Feedback Queue (MLFQ):** Excellent for heuristics, but complex, easily gameable by userspace, and mathematically difficult to prove fairness.
3. **Proportional Fair-Share (Virtual Runtime):** Threads receive CPU time proportional to their weight. I/O bound threads get latency boosts when waking up because their virtual runtime lags behind CPU-bound threads.
4. **Extensible Scheduling Classes:** An overarching framework where different policies (Fair-Share, RT, Idle) coexist.

## 4. Selected Contract
Caelum adopts an **Extensible Scheduling Class architecture**, with the default class providing **Proportional Fair-Share**.

### 4.1 Schedulable Entity & States
- **Entity:** The `thread_t` is the sole schedulable entity. Processes are resource containers.
- **States:**
  - `CREATED`: Initializing.
  - `RUNNABLE`: Ready to execute, waiting in a scheduler queue.
  - `RUNNING`: Currently executing on a CPU.
  - `BLOCKED`: Waiting on a synchronization primitive, IPC, or async I/O. Consumes 0 CPU.
  - `DEAD`: Terminated.

### 4.2 SMP & Migration Invariants
- **STRICT INVARIANT:** A thread must **never** be in the `RUNNING` state on multiple CPUs simultaneously.
- **STRICT INVARIANT:** A CPU must completely save a thread's architectural context (GPRs, FPU, CR3) and issue memory barriers before marking the thread `RUNNABLE` or `BLOCKED` for another CPU to pick up.
- **Migration:** Allowed. A thread may migrate between CPUs.
- **NUMA Locality:** The scheduler should prefer placing a thread on the same CPU/NUMA node to maximize cache warmth, but correctness must never depend on locality.

### 4.3 Fairness and Starvation
- **Normal Class:** Indefinite starvation is **strictly forbidden**. Every `RUNNABLE` thread in the normal class must eventually receive CPU time.
- **RT Class (Phase 50):** An RT thread *is* permitted to starve normal threads. Access to the RT class requires explicit capability authority to prevent unprivileged DoS.

### 4.4 Latency vs Throughput
- **Latency (Wakeup):** The contract guarantees a measurable design objective to minimize wakeup latency. When a blocked thread is awakened (e.g., async I/O completes), it should preempt a lower-priority running thread if possible.
- **Throughput:** Context switches have non-trivial overhead. The scheduler will utilize a defined minimum time-slice (quantum) to prevent thrashing between equal-priority CPU-bound threads.

### 4.5 Preemption & Critical Sections (Phase 46)
- **Contract:** The Caelum kernel will be **preemptible**.
- A thread executing in kernel space (e.g., during a long syscall) can be preempted by a timer interrupt, *unless* it is explicitly inside a critical section (holding a spinlock or with IRQs disabled).

### 4.6 Priorities & Priority Inversion
- Dynamic priorities are supported.
- **Priority Inversion:** The contract explicitly requires that blocking synchronization primitives (e.g., mutexes) implemented in the future must support **Priority Inheritance** to prevent unbounded priority inversion deadlocks.

### 4.7 Idle Behavior
- When no threads are `RUNNABLE` on a CPU, the CPU enters an idle state (e.g., `hlt`). CPUs must not busy-spin waiting for work unless acting in an ultra-low-latency RT capacity.

### 4.8 Yield Semantics
- `sys_yield` is a voluntary hint. The thread transitions from `RUNNING` to `RUNNABLE`, allowing other threads of equal or higher priority to execute. If no such threads exist, the yielding thread may immediately resume. It does not cause starvation.

## 5. Explicit Deferrals (Phase 46-51)
This phase defines the *contract*. It does **not** implement:
- Timer interrupts or run queues (Phase 46).
- The actual Fair-Share / RT algorithms (Phase 47).
- SMP load balancing or CPU stealing (Phase 48).
- NUMA migration heuristics (Phase 49).
- Hard deadline guarantees (Phase 50).

## 6. Consequences
- **Positive:** Caelum now has a rigorous set of rules for concurrent execution, protecting the system against SMP races and scheduling DoS attacks.
- **Negative:** Implementing a fully preemptible kernel (Phase 46) is significantly more complex than a non-preemptible one, requiring meticulous tracking of preempt-disable counters.
