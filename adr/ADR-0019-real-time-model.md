# ADR 0019: Real-Time Model and Capability Architecture

## 1. Status
**Accepted** (Phase 50)

## 2. Context
Following the completion of the proportional fair-share scheduler (Phase 47), SMP per-CPU runqueues and CPU affinity (Phase 48), and NUMA locality-aware scheduling (Phase 49), Phase 50 mandates determining whether Caelum supports:
- Soft Real-Time
- Hard Real-Time
- Deadline Scheduling

The overarching roadmap directive in `Phases.md` establishes the guiding principle:
> *"No hard guarantees without formal analysis."*

Previous planning documents and phase reports colloquially referenced future real-time classes (`SCHED_FIFO`, `SCHED_RR`, `SCHED_DEADLINE`), admission control, and priority inheritance as potential Phase 50 additions. However, implementing real-time scheduling without foundational high-resolution timer hardware (Phases 55–57), priority-inheritance synchronization primitives, and formal worst-case execution time (WCET) verification produces false guarantees, misleading application developers and jeopardizing system stability.

This ADR establishes the architectural reality of real-time support in Caelum, delineates supported capabilities from explicit non-guarantees, and sets boundaries for future scheduler development.

---

## 3. Decision Drivers
1. **Architectural Truthfulness:** Do not claim real-time guarantees that the underlying hardware abstraction, synchronization primitives, memory allocator, or interrupt architecture cannot deterministically satisfy.
2. **Roadmap Compliance:** Maintain strict phase boundaries; Phase 50 is a determination and modeling phase, avoiding speculative implementations of unverified RT schedulers.
3. **Safety & Security:** Prevent unprivileged processes from hijacking CPU resources or causing unbounded denial of service under the guise of "real-time priority."
4. **General-Purpose Focus:** Preserve Caelum's primary identity as a modern, high-throughput, capability-secure, general-purpose operating system.

---

## 4. Evaluated Real-Time Models

### 4.1 Dual-Kernel Architecture (e.g., RTLinux, RTAI, Xenomai)
- **Concept:** Run a minimal hard real-time micro-kernel beneath or alongside the main operating system. The general-purpose Caelum kernel would run as the lowest-priority background task of the RT executive.
- **Evaluation:** Rejected. Requires maintaining two separate driver stacks, dual ABI layers, and dual execution contexts. Unnecessary complexity that runs counter to Caelum's cohesive architecture.

### 4.2 Fully Preemptible Real-Time Kernel (e.g., Linux PREEMPT_RT)
- **Concept:** Convert all kernel spinlocks into sleeping, priority-inheriting mutexes; force all hardware interrupt handlers into preemptible kernel threads; make almost every line of kernel code preemptible.
- **Evaluation:** Rejected for the current architecture. Caelum currently uses ticket spinlocks with interrupts disabled for core structures (runqueues, PMM, slab). Transforming the synchronization model would require vast architectural redesign, significantly reducing normal throughput while still falling short of formal hard real-time guarantees without static WCET proof.

### 4.3 General-Purpose Preemptive Kernel with Best-Effort Soft Real-Time (Selected)
- **Concept:** Maintain the existing proportional fair-share scheduler, per-CPU runqueues, and NUMA-aware placement. Provide soft real-time responsiveness via scheduling classes (`SCHED_CLASS_NORMAL` strictly preempts `SCHED_CLASS_BACKGROUND`), dynamic thread weights, low-latency wakeup bonuses, and CPU affinity pinning. Explicitly reject hard real-time guarantees. Provide an extensible architectural slot for future deadline scheduling once high-resolution timers exist.
- **Evaluation:** Selected. Accurately reflects Caelum's technical reality, delivers excellent low-latency performance for interactive and multimedia workloads, avoids speculative complexity, and complies strictly with the Phase 50 contract.

---

## 5. Architectural Decisions

### 5.1 Soft Real-Time Verdict: PARTIAL / BEST-EFFORT
Caelum provides **best-effort soft real-time support**.
- **Mechanisms Provided:**
  1. *Priority Preemption:* `SCHED_CLASS_NORMAL` strictly preempts `SCHED_CLASS_BACKGROUND` on timer ticks, reschedule IPIs, and voluntary yields.
  2. *Proportional Weighting:* Threads requiring higher CPU throughput and lower dispatch latency receive higher weights ($10 \le \text{weight} \le 1000$).
  3. *Latency Bonus on Wakeup:* Threads waking from I/O or IPC receive a bounded latency bonus (`local_min_vruntime - latency_bonus`), prioritizing them ahead of compute-bound background threads.
  4. *CPU Affinity & NUMA Partitioning:* Latency-sensitive threads can be pinned to dedicated CPUs or NUMA nodes via `thread_set_affinity()`, isolating them from general system workloads.
- **Non-Guarantees:**
  - No deterministic maximum dispatch latency.
  - No admission control to prevent thread starvation under heavy normal-class load.
  - Preemption latency is bounded only by the coarse ~10ms LAPIC periodic timer tick.

### 5.2 Hard Real-Time Verdict: UNSUPPORTED
Caelum explicitly **does not support hard real-time**.
- **Architectural Blockers:**
  1. *Unbounded Priority Inversion:* Caelum's ticket spinlocks (`spinlock_t`) and reader-writer spinlocks (`rwlock_t`) do not implement Priority Inheritance Protocol (PIP) or Priority Ceiling Protocol (PCP). A high-urgency thread can be blocked indefinitely by a low-urgency lock holder.
  2. *Unbounded Interrupt-Disabled Paths:* Kernel critical sections (`cli` / `irqsave`) in `pmm_alloc()`, `tlb_shootdown()`, and `kernel_print()` have no verified upper bound on execution duration.
  3. *Virtual Memory Paging:* Demand paging, copy-on-write page faults, and linear physical frame bitmap scans introduce multi-millisecond non-deterministic stalls.
  4. *Coarse Periodic Timers:* The LAPIC timer fires at ~10ms intervals without one-shot high-resolution capability.
- **Mandatory Policy:** Caelum must **never** be used in life-critical, safety-critical, hard real-time industrial robotics, or avionics systems requiring guaranteed deadline completion.

### 5.3 Deadline Scheduling Verdict: UNSUPPORTED (ARCHITECTURALLY COMPATIBLE)
Deadline scheduling (e.g. EDF / CBS) is **unsupported in the current kernel**, but the architecture remains **forward-compatible**.
- **Current State:** Zero deadline infrastructure exists (no deadline fields in `thread_t`, no deadline runqueues, no admission control, no deadline syscalls).
- **Future Integration Path:** ADR-0018 defined an extensible scheduling class hierarchy. A future `SCHED_CLASS_DEADLINE` may be implemented above `SCHED_CLASS_NORMAL`.
- **Prerequisites for Future Implementation:**
  1. High-resolution timer infrastructure (Phases 55–57) to trigger sub-millisecond scheduling events.
  2. Mathematical admission control ($\sum C_i / T_i \le 1.0$) backed by capability rights to prevent denial of service.
  3. Memory locking (`mlock`) to eliminate page fault latency for deadline threads.

---

## 6. Subsystem Invariants & Latency Boundaries

1. **Synchronization Invariant:**
   - Ticket spinlocks must remain bounded in length. Kernel developers must never perform memory allocation, unbounded linear searches, or serial I/O while holding a spinlock.
2. **Interrupt Masking Invariant:**
   - Disabling interrupts (`cli`, `spinlock_acquire_irqsave`) must be restricted to minimal, localized register or state updates. Long-running routines must remain interruptible.
3. **Serial Logging Invariant:**
   - Synchronous serial output (`0x3F8`) in `kernel_print()` is a diagnostic facility and must not be used in performance-sensitive fast paths.

---

## 7. Explicit Non-Guarantees
The Caelum kernel makes the following explicit non-guarantees:
- **No WCET Bounds:** No kernel operation has a mathematically proven worst-case execution time.
- **No Hard Deadline Satisfaction:** The kernel will make no attempt to abort or compensate for missed application deadlines.
- **No Immunity from Priority Inversion:** Higher-priority threads may be temporarily blocked by lower-priority threads holding shared locks.

---

## 8. Roadmap & Phasing Alignment
- **Phase 50:** Architectural model defined and codified (this document).
- **Phase 51:** Scheduler benchmarking (measuring actual context-switch, wakeup, and scheduling latencies).
- **Phases 52–57:** Core interrupt and timer enhancements, including APIC, MSI, tickless scheduling, and high-resolution timers.
- **Future Real-Time Work:** Formal evaluation of admission control and deadline classes deferred until high-resolution timers are operational.
