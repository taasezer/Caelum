# Phase 50 Understanding: Real-Time Model

## 1. Exact Phase 50 Contract from `Phases.md`

From [`Phases.md`](file:///c:/Users/tahas/Caelum/Phases.md) (lines 892–900):

```text
# PHASE 50 — Real-Time Model

Determine whether Caelum supports:

- soft real-time
- hard real-time
- deadline scheduling

No hard guarantees without formal analysis.
```

### 1.1 Strict Phase Boundaries

- **Phase 49 (CLOSED):** NUMA Scheduling (CPU locality, memory locality, migration, balancing).
- **Phase 50 (CURRENT):** Real-Time Model and Capability Determination.
  - This phase is a **determination and architectural modeling phase**, *not* authorization to implement new real-time scheduler classes, queues, syscalls, or timer infrastructure.
  - Mandatory negative scope: Do **not** add `SCHED_FIFO`, `SCHED_RR`, EDF, deadline runqueues, RT priority queues, RT syscalls, deadline syscalls, admission control implementation, priority inheritance, high-resolution timers, tickless scheduling, or benchmark suites.
  - Core principle: *"No hard guarantees without formal analysis."*
- **Phase 51 (DEFERRED / MUST NOT START):** Scheduler Benchmarking (context-switch latency, wake-up latency, scheduling latency, throughput, fairness, scalability, CPU utilization).
- **Part IX: Interrupts and Timers (Phases 52–57, DEFERRED):**
  - Phase 52: Interrupt Architecture
  - Phase 53: APIC Architecture
  - Phase 54: MSI / MSI-X
  - Phase 55: Timer Architecture
  - Phase 56: Tickless Scheduling
  - Phase 57: High-Resolution Timers

---

## 2. Phase 50 Entry Repository Baseline

- **Base Commit:** `80e537f` (*"Phase 49: NUMA Scheduling - Production closure, multi-node SRAT parsing, NUMA distance matrix, memory-aware placement, NUMA-aware work stealing, canonical report"*)
- **Working Tree State:** Clean production source tree; only `limine` submodule modified pointer and `qemu_output.txt` untracked/modified. No untracked production files.
- **Production Source Code Hierarchy:**
  - Scheduler core: [`kernel/core/scheduler.c`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c), [`kernel/include/sched/scheduler.h`](file:///c:/Users/tahas/Caelum/kernel/include/sched/scheduler.h)
  - Thread management: [`kernel/core/thread.c`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c), [`kernel/include/sched/thread.h`](file:///c:/Users/tahas/Caelum/kernel/include/sched/thread.h)
  - Context switching: [`kernel/arch/x86_64/switch.S`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/switch.S)
  - Interrupt & Trap handling: [`kernel/arch/x86_64/idt.S`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/idt.S), [`kernel/arch/x86_64/idt.c`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/idt.c)
  - SMP & LAPIC: [`kernel/arch/x86_64/smp.c`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.c), [`kernel/arch/x86_64/smp.h`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.h)
  - NUMA subsystem: [`kernel/core/numa.c`](file:///c:/Users/tahas/Caelum/kernel/core/numa.c), [`kernel/include/mm/numa.h`](file:///c:/Users/tahas/Caelum/kernel/include/mm/numa.h)
  - Memory management: [`kernel/core/pmm.c`](file:///c:/Users/tahas/Caelum/kernel/core/pmm.c), [`kernel/core/vmm.c`](file:///c:/Users/tahas/Caelum/kernel/core/vmm.c), [`kernel/core/tlb.c`](file:///c:/Users/tahas/Caelum/kernel/core/tlb.c)
  - IPC: [`kernel/core/ipc.c`](file:///c:/Users/tahas/Caelum/kernel/core/ipc.c), [`kernel/include/ipc/ipc.h`](file:///c:/Users/tahas/Caelum/kernel/include/ipc/ipc.h)
  - Synchronization: [`kernel/include/sync/spinlock.h`](file:///c:/Users/tahas/Caelum/kernel/include/sync/spinlock.h), [`kernel/include/sync/rwlock.h`](file:///c:/Users/tahas/Caelum/kernel/include/sync/rwlock.h), [`kernel/include/sync/atomic.h`](file:///c:/Users/tahas/Caelum/kernel/include/sync/atomic.h)
- **Authoritative ADRs Inspected:**
  - [`ADR-0009-kernel-heap-architecture.md`](file:///c:/Users/tahas/Caelum/adr/ADR-0009-kernel-heap-architecture.md)
  - [`ADR-0010-dma-memory-architecture.md`](file:///c:/Users/tahas/Caelum/adr/ADR-0010-dma-memory-architecture.md)
  - [`ADR-0011-numa-architecture.md`](file:///c:/Users/tahas/Caelum/adr/ADR-0011-numa-architecture.md)
  - [`ADR-0012-virtual-memory-architecture.md`](file:///c:/Users/tahas/Caelum/adr/ADR-0012-virtual-memory-architecture.md)
  - [`ADR-0013-page-table-architecture.md`](file:///c:/Users/tahas/Caelum/adr/ADR-0013-page-table-architecture.md)
  - [`ADR-0014-vmo-architecture.md`](file:///c:/Users/tahas/Caelum/adr/ADR-0014-vmo-architecture.md)
  - [`ADR-0015-memory-reclamation.md`](file:///c:/Users/tahas/Caelum/adr/ADR-0015-memory-reclamation.md)
  - [`ADR-0016-ipc-architecture.md`](file:///c:/Users/tahas/Caelum/adr/ADR-0016-ipc-architecture.md)
  - [`ADR-0017-async-io-architecture.md`](file:///c:/Users/tahas/Caelum/adr/ADR-0017-async-io-architecture.md)
  - [`ADR-0018-scheduling-contract.md`](file:///c:/Users/tahas/Caelum/adr/ADR-0018-scheduling-contract.md)

---

## 3. Reconstruction of Current Subsystems from Source

### 3.1 Scheduler Model
- **Structure:** Per-CPU runqueues (`struct run_queue rq` in `struct cpu_local_data`, [`kernel/arch/x86_64/smp.h:73`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.h#L73)).
- **Classes:** Two distinct classes implemented:
  - `SCHED_CLASS_NORMAL` (0): Proportional fair-share based on virtual runtime (`vruntime`), indexed via singly linked list ordered by `vruntime` ascending (`rq.normal_head`), with dynamic weight adjustments ($10 \le \text{weight} \le 1000$).
  - `SCHED_CLASS_BACKGROUND` (1): Strict starvation-subordinate batch class, FIFO queue (`rq.bg_head` to `rq.bg_tail`). A background thread is only executed if `rq.normal_count == 0` and the current thread is not `SCHED_CLASS_NORMAL`.
- **Preemption Rule:**
  - `SCHED_CLASS_NORMAL` strictly preempts `SCHED_CLASS_BACKGROUND` at every scheduling event.
  - Within `SCHED_CLASS_NORMAL`, preemption occurs at a timer tick if `rq.normal_head->vruntime < current->vruntime` ([`kernel/core/scheduler.c:932-934`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L932-L934)).
- **Virtual Runtime Update:**
  - $\Delta \text{exec} = \text{now} - \text{exec\_start}$.
  - $\Delta \text{vruntime} = (\Delta \text{exec} \times \text{SCHED\_WEIGHT\_DEFAULT}) / \text{weight}$.
  - Monotonicity enforced: `current->vruntime += delta_vruntime;` and `local_min_vruntime = max(local_min_vruntime, min(current->vruntime, head->vruntime))`.

### 3.2 Preemption Model
- **Mechanism:** Timer-driven preemption via LAPIC periodic timer interrupt (vector 32, [`kernel/arch/x86_64/smp.c:94`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.c#L94)) and inter-processor interrupt (IPI vector 34, `RESCHED_IPI_VECTOR`).
- **Granularity:** Timer ticks fire periodically (LAPIC count 200,000, ~10ms interval).
- **Critical Sections:**
  - The kernel is **partially preemptible**: when code executes in kernel mode with interrupts enabled, an interrupt will preempt the thread unless a lock with `irqsave` is held.
  - However, all scheduler operations (`rq_locks[cpu_id]`), thread state transitions, PMM allocations, and context switching execute with local interrupts disabled (`cli` via `spinlock_acquire_irqsave`).
  - There is **no preempt_count** or fine-grained kernel preemption counter; kernel preemption is suppressed simply by disabling hardware interrupts (`cli`).

### 3.3 Timer Model
- **Hardware:** Local APIC timer in periodic mode (`lapic_write(0x320, 32 | 0x20000)` in [`kernel/arch/x86_64/smp.c:94`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.c#L94)).
- **Resolution:** Coarse, fixed periodic tick. No high-resolution timer hardware programming (HPET, LAPIC one-shot, TSC-deadline) exists.
- **Timer Queues:** None. No callback timer wheel, red-black timer tree, or deadline sleep queues exist. Threads can yield or block on channels, but cannot request sub-millisecond sleeps or precise deadline wakeups.

### 3.4 Interrupt Model
- **IDT Configuration:** Fixed IDT initialized in [`kernel/arch/x86_64/idt.S`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/idt.S).
- **Interrupt Gates:** All IDT gates use type `0x8E` (Interrupt Gate, DPL 0), meaning hardware automatically clears `RFLAGS.IF` upon vector entry.
- **Nesting:** Interrupt handlers run with interrupts disabled unless explicitly re-enabled via `sti`. Timer interrupts acknowledge LAPIC EOI immediately (`lapic_send_eoi()`), then call `scheduler_yield(true)`.
- **IPI Vectors:**
  - Vector 33: TLB Shootdown (`TLB_IPI_VECTOR`).
  - Vector 34: Reschedule IPI (`RESCHED_IPI_VECTOR`).

### 3.5 Locking and Synchronization Model
- **Ticket Spinlocks (`spinlock_t`, [`kernel/include/sync/spinlock.h`](file:///c:/Users/tahas/Caelum/kernel/include/sync/spinlock.h)):**
  - Fair FIFO acquisition (`ticket` vs `serving`).
  - Strict FIFO order prevents starvation among equal threads, but introduces **unbounded priority inversion** in real-time scenarios (a high-priority task must wait behind every lower-priority thread that already drew a ticket).
  - No Priority Inheritance Protocol (PIP) and no Priority Ceiling Protocol (PCP).
- **Writer-Preferring RWLocks (`rwlock_t`, [`kernel/include/sync/rwlock.h`](file:///c:/Users/tahas/Caelum/kernel/include/sync/rwlock.h)):**
  - Yields to waiting writers to prevent writer starvation.
  - Completely priority-blind; low-priority writers block high-priority readers, and low-priority readers block high-priority writers.
- **Sleeping/Blocking Locks:**
  - Caelum currently possesses *no* sleeping mutexes, semaphores, or condition variables. Threads either spin or block on IPC channels.

### 3.6 SMP & NUMA Scheduling Model
- **Per-CPU Queues:** Independent runqueue locks `rq_locks[MAX_CPUS]` minimize lock contention across unrelated CPUs.
- **CPU Affinity:** `thread_set_affinity(thread, mask)` strictly confines threads to designated CPU bitmasks.
- **Work Stealing:** Idle or background-only CPUs attempt work stealing from overloaded CPUs within the same NUMA node first (distance 10), then across nodes in increasing distance order ([`kernel/core/scheduler.c:380-450`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L380-L450)).
- **Migration & vruntime Normalization:** Cross-CPU migrations re-anchor `vruntime` to destination `local_min_vruntime` and clamp it to prevent starvation or debt evasion.

---

## 4. Evaluation of Real-Time Capabilities

### 4.1 Soft Real-Time (SRT)

#### Definition
A system supports **Soft Real-Time** if it provides mechanisms to prioritize time-sensitive tasks and minimize latency, such that deadlines are met with high probability under typical operating conditions. In soft real-time, missing a deadline degrades system responsiveness or quality of service, but does not cause catastrophic system failure.

#### Current Kernel Capabilities Supporting Soft Real-Time
1. **Preemptive Scheduling:** A running task is preempted at every periodic timer tick if a higher-urgency task or lower-vruntime task is runnable.
2. **Class-Based Priority:** `SCHED_CLASS_NORMAL` strictly preempts `SCHED_CLASS_BACKGROUND`. Background/batch processing cannot starve interactive or latency-sensitive normal tasks.
3. **Weight Differentiation:** Proportional weights allow time-critical threads to receive larger CPU shares and smaller vruntime increments per execution unit.
4. **Latency Sensitivity on Wakeup:** When a blocked thread wakes up, its vruntime is bounded by `local_min_vruntime - latency_bonus`, allowing it to preempt CPU hogs immediately.
5. **CPU Affinity and NUMA Partitioning:** `thread_set_affinity` allows reserving specific CPUs for latency-sensitive tasks, isolating them from general workloads and preventing cross-node memory latency degradation.

#### Deficiencies Preventing Hard or Guaranteed Soft-RT Bounds
1. **No Admission Control:** Any thread can be spawned or assigned high weight, leading to overload and unbounded scheduling delay.
2. **Coarse Timer Ticks (~10ms):** Preemption latency within the normal class is tied to the ~10ms LAPIC tick; sub-millisecond responsiveness cannot be guaranteed.
3. **Unbounded Contention on Shared Spinlocks:** Ticket spinlocks and rwlocks have no timeout and no priority boosting.
4. **Demand Paging and Page Allocation Delays:** Memory allocation (`pmm_alloc`) performs linear bitmap scans and can trigger synchronous reclaim or OOM killing.

#### Verdict: **PARTIAL / LIMITED**
Caelum supports **best-effort soft real-time** suitable for interactive audio/video, responsive UI, and async I/O event loops via scheduling classes, weights, and CPU affinity. However, it provides **no bounded latency guarantees**.

---

### 4.2 Hard Real-Time (HRT)

#### Definition
A system supports **Hard Real-Time** if and only if it guarantees that every critical task will complete before its deadline under all anticipated system conditions. Missing even a single deadline is considered a fatal system failure. Hard real-time requires mathematically proven Worst-Case Execution Time (WCET) bounds, bounded interrupt latency, and deterministic resource access.

#### Authoritative Contract Requirement
> *"No hard guarantees without formal analysis."*

#### Subsystem Inspection & Failure Analysis
Hard real-time is strictly **unsupported** in Caelum due to multiple fundamental architectural unbounded delays:

1. **Unbounded Priority Inversion:**
   - Ticket spinlocks (`spinlock_t`) enforce strict FIFO order. If a low-priority thread holds a lock (e.g. `pmm_lock`, `vmm_lock`, or `chan->lock`), and a hard real-time thread requests the lock, the RT thread must wait.
   - If medium-priority threads execute on other cores or preempt the lock holder, the lock holder is delayed, and the RT thread experiences unbounded blocking.
   - Caelum has no Priority Inheritance Protocol (PIP) and no Priority Ceiling Protocol (PCP).
2. **Unbounded Interrupt-Disabled Sections:**
   - Local interrupts are disabled (`cli` / `spinlock_acquire_irqsave`) across wide tracts of code:
     - `pmm_alloc()`: Scans up to millions of bitmap frames with interrupts disabled.
     - `tlb_shootdown()`: Holds a global spinlock and spins with interrupts disabled waiting for remote IPI acknowledgments.
     - `kernel_print()`: Performs synchronous `outb(0x3F8)` byte-by-byte with interrupts disabled.
   - None of these paths have been formally bounded or verified for WCET.
3. **Synchronous Multiprocessor Dependencies:**
   - In `tlb_shootdown()`, if a remote core is executing an interrupt-disabled section, it cannot acknowledge vector 253. The calling core spins with interrupts disabled indefinitely until the remote core re-enables interrupts.
4. **Virtual Memory Non-Determinism:**
   - Dynamic page allocation, demand paging, Copy-on-Write (COW) page duplication, and page table walks have non-deterministic latency. Caelum lacks memory locking (`mlock`) to pin and pre-fault real-time address spaces.
5. **Hardware Timer Limitations:**
   - The LAPIC timer runs at a fixed, uncalibrated periodic count (200,000). There are no high-resolution event timers (oneshot APIC, TSC-deadline, HPET) to trigger sub-millisecond task releases.
6. **Hardware Microarchitectural Non-Determinism:**
   - System Management Interrupts (SMI / SMM), cache replacement, memory bus contention, and NUMA interconnect delays are neither modeled nor statically bounded.

#### Formal Analysis Required Before Hard Real-Time Could Ever Be Claimed
1. Static WCET analysis of every kernel code path executed while interrupts or preemption are disabled.
2. Formal proof of bounded priority inversion via verified Priority Ceiling Protocol (PCP) or immediate ceiling inheritance.
3. Replacement of unbounded linear algorithms (e.g. bitmap scanning in PMM) with constant-time $O(1)$ buddy or TLSF allocators.
4. Lockless, non-blocking IPI communication and asynchronous TLB shootdown or core isolation.
5. Static schedulability analysis (e.g. Rate Monotonic Analysis [RMA] or Response Time Analysis [RTA]) under worst-case hardware assumptions.

#### Verdict: **NO / UNSUPPORTED**
Hard real-time is **not supported** in Caelum and cannot be claimed without formal WCET analysis and architectural overhaul.

---

### 4.3 Deadline Scheduling

#### Definition
Deadline scheduling is an algorithmic scheduling model—most prominently Earliest Deadline First (EDF) or Constant Bandwidth Server (CBS)—where tasks are parameterized by a computation budget $(C)$, a period $(T)$, and a relative deadline $(D)$. At runtime, the scheduler selects the runnable task with the earliest absolute deadline ($d_i = t_{\text{release}} + D_i$) to execute next.

#### Existing Mechanisms in Caelum
- **Zero Deadline Infrastructure:**
  - `struct thread` contains no `deadline`, `period`, `budget`, or `runtime_remaining` fields ([`kernel/include/sched/thread.h:40-75`](file:///c:/Users/tahas/Caelum/kernel/include/sched/thread.h#L40-L75)).
  - Runqueues have no earliest-deadline sorted tree or queue.
  - There are no deadline syscall ABIs (no `sched_setattr` or `deadline_create`).
  - There is no admission control algorithm ($\sum \frac{C_i}{T_i} \le U_{\text{max}}$).

#### Architectural Compatibility for Future Integration
- **Extensible Scheduling Class Framework:**
  - ADR-0018 defined an extensible hierarchy of scheduling classes.
  - While deadline scheduling is not currently implemented, the architecture cleanly accommodates a future `SCHED_CLASS_DEADLINE` positioned above `SCHED_CLASS_NORMAL`.
  - When implemented, `SCHED_CLASS_DEADLINE` would preempt `SCHED_CLASS_NORMAL` upon job release, provided strict admission control and high-resolution timers (Phase 57) are in place.

#### Verdict: **NO / UNSUPPORTED (ARCHITECTURALLY COMPATIBLE)**
Deadline scheduling is **not implemented** in the current kernel, but the scheduling class architecture is structured to permit its future addition.

---

## 5. Subsystem Latency & Boundedness Analyses

| Subsystem | Latency Characteristics | Determinism Bound | Impact on Real-Time Guarantees |
| :--- | :--- | :--- | :--- |
| **Scheduler Runqueue** | Single linked-list traversal, lock with `irqsave` | $O(N)$ where $N \le \text{threads}$ | Bounded by max threads per queue, but $O(N)$ search adds jitter |
| **Ticket Spinlocks** | FIFO spinning with `cpu_relax()` | Unbounded under contention; no PIP | Unbounded priority inversion fatal to Hard RT |
| **RWLocks** | Writer-preferring spinlock | Unbounded; readers blocked by writers | Priority-blind; delays high-priority threads |
| **Physical Memory (PMM)** | Linear bitmap scan across frames | $O(M)$ frames (up to millions of bits) | Unbounded latency; can trigger synchronous reclaim/OOM |
| **Virtual Memory (VMM)** | Linked list VMA traversal, demand page faults | Unbounded page faults and frame copies | Page faults in time-critical paths destroy determinism |
| **TLB Shootdown** | Global spinlock + IPI broadcast + remote ACK spin | Unbounded; waits for remote cores with IRQs disabled | Remote cores holding locks delay all CPUs |
| **IPC Channels** | Spinlock over bounded circular ring buffer | $O(\text{msg\_len})$ memory copy under lock | No priority ordering on waiting threads |
| **Serial / Logging** | Synchronous byte-by-byte port `0x3F8` I/O under lock | $\sim 87\,\mu\text{s}$ per char ($\ge 3.5\,\text{ms}$ per line) | Stalls CPU with interrupts disabled during logging |
| **LAPIC Timer** | Periodic countdown (200,000 count, ~10ms) | Fixed coarse periodic tick | Cannot deliver sub-millisecond precision or oneshot triggers |

---

## 6. Architectural Decision for Caelum

Caelum is explicitly classified as a **General-Purpose Operating System with Best-Effort Soft Real-Time Capabilities**.

1. **Production Status:**
   - General-purpose workloads: **Fully Supported**.
   - Best-effort Soft Real-Time: **Partially Supported** via preemption, thread weights, and CPU affinity.
   - Hard Real-Time: **Strictly Unsupported**.
   - Deadline Scheduling: **Unsupported (Architecturally Compatible)**.
2. **Explicit Non-Guarantees:**
   - Caelum does *not* guarantee worst-case dispatch latencies.
   - Caelum does *not* guarantee completion before deadlines.
   - Caelum does *not* guarantee absence of priority inversion.
   - Caelum must *never* be deployed in safety-critical, life-support, or hard real-time industrial control environments.
3. **Future Roadmap Alignment:**
   - High-resolution timers and one-shot LAPIC/HPET support will be addressed in **Phases 55–57**.
   - Performance and latency characterization will be performed in **Phase 51 (Scheduler Benchmarking)**.
