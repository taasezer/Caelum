# Phase 50 Understanding: Real-Time Model

> **Revision note (final audit):** This document records the Phase-50 understanding baseline. The final source-consistency and defect closure audit established:
> - weights are 1..65536 (default 1024), not 10..1000, and Δv scales by 1024, not 100;
> - monotonic vruntime progression within NORMAL does not provide formal starvation-freedom or bounded waiting time;
> - IF = 0 hardware masking latency is strictly separated from unbounded algorithmic execution latency;
> - the TLB IPI vector is 253, not 33;
> - the SMP TLB shootdown deadlock was confirmed and resolved in production source (`smp.c`, `smp.h`, `tlb.c`, `vmm.c`);
> - IPC is non-blocking and has no wait queues;
> - the LAPIC tick period is uncalibrated, not "~10 ms";
> - syscalls and exception handlers run entirely with IF = 0;
> - the cited header paths were corrected.
>
> [`PHASE-050-report.md`](file:///c:/Users/tahas/Caelum/docs/phases/PHASE-050-report.md) is the canonical, source-anchored record.

## 1. Exact Phase 50 Contract

From [`Phases.md`](file:///c:/Users/tahas/Caelum/Phases.md#L892-L900):

```text
# PHASE 50 — Real-Time Model

Determine whether Caelum supports:

- soft real-time
- hard real-time
- deadline scheduling

No hard guarantees without formal analysis.
```

Phase 50 is a determination and modeling phase. Phase 51 (Scheduler Benchmarking) and Phases 52–57 (interrupts and timers) are out of scope.

## 2. Baseline and Sources

- **Entry commit:** `80e537f`. At entry, only the `limine` pointer and `qemu_output.txt` were modified.
- **Source files (actual paths):**
  - Scheduler and threads: [`kernel/core/scheduler.c`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c), [`kernel/core/thread.c`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c), [`kernel/include/thread.h`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h)
  - Arch entry and SMP: [`kernel/arch/x86_64/switch.S`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/switch.S), [`kernel/arch/x86_64/idt.S`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/idt.S), [`kernel/arch/x86_64/syscall.S`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/syscall.S), [`kernel/arch/x86_64/syscall.c`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/syscall.c), [`kernel/arch/x86_64/smp.c`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.c), [`kernel/arch/x86_64/smp.h`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.h)
  - NUMA: [`kernel/core/numa.c`](file:///c:/Users/tahas/Caelum/kernel/core/numa.c), [`kernel/include/numa.h`](file:///c:/Users/tahas/Caelum/kernel/include/numa.h)
  - Memory: [`kernel/core/pmm.c`](file:///c:/Users/tahas/Caelum/kernel/core/pmm.c), [`kernel/core/slab.c`](file:///c:/Users/tahas/Caelum/kernel/core/slab.c), [`kernel/core/vmm.c`](file:///c:/Users/tahas/Caelum/kernel/core/vmm.c), [`kernel/core/tlb.c`](file:///c:/Users/tahas/Caelum/kernel/core/tlb.c)
  - IPC: [`kernel/core/ipc.c`](file:///c:/Users/tahas/Caelum/kernel/core/ipc.c)
  - Synchronization: [`kernel/include/sync/spinlock.h`](file:///c:/Users/tahas/Caelum/kernel/include/sync/spinlock.h), [`kernel/include/sync/rwlock.h`](file:///c:/Users/tahas/Caelum/kernel/include/sync/rwlock.h), [`kernel/include/sync/atomic.h`](file:///c:/Users/tahas/Caelum/kernel/include/sync/atomic.h)
- **ADRs:** ADR-0001 through ADR-0018, especially [`ADR-0018-scheduling-contract.md`](file:///c:/Users/tahas/Caelum/adr/ADR-0018-scheduling-contract.md).
- **Prior phase documents:** `docs/phases/PHASE-045` through `PHASE-049`, both `-understanding.md` and `-report.md`.

## 3. Reconstructed State

### Scheduler
- **Per-CPU runqueues:** `rq_locks[64]`.
- **NORMAL class:** vruntime-sorted list. **BACKGROUND class:** FIFO, always yields to NORMAL.
- **Weights:** `SCHED_WEIGHT_DEFAULT = 1024`, `MIN = 1`, `MAX = 65536`, clamped at every use.
- **vruntime update:** `Δv = max(1, Δexec_tsc × 1024 / w)`.
- **Enqueue floor:** `local_min_vruntime − 2,000,000 × 1024 / w`.
- **Defaults are fixed:** class and weight are always NORMAL/1024 at creation. No setter or ABI exists.

### Preemption
- Involuntary preemption comes from the periodic LAPIC tick (vector 32).
- Reschedule IPIs (vector 34) trigger an evaluation under the same rules as a tick.
- Voluntary yields always switch when another thread is runnable.
- A local enqueue does not reschedule immediately.
- No return-path scheduling check exists.

### IF state
- Syscalls run with IF = 0 (`FMASK = 0x47700`, and `syscall.S` has no `sti`).
- All IDT entries are interrupt gates, so handlers also run with IF = 0.
- Only kernel threads (after `thread_start_stub`) and idle loops run kernel code with IF = 1.

### Timer
- Periodic LAPIC timer with initial count 200000.
- The divide register is never programmed and the timer is never calibrated, so the period depends on the platform.
- No one-shot mode, high-resolution timer, timer queue, or tickless mode.

### Synchronization
- Ticket spinlocks and a writer-preferring rwlock.
- No priority inheritance or ceiling mechanism, and no sleeping locks.
- `THREAD_STATE_BLOCKED` is never assigned.

### IPC
- Non-blocking: `ERR_WOULD_BLOCK` when a channel is full or empty. Copies happen under `chan->lock`, bounded by `MAX_IPC_MSG_SIZE = 4096` bytes.

### Memory
- Global PMM bitmap scanned linearly under `pmm_lock` with IF = 0; synchronous reclaim and OOM on exhaustion.
- Demand paging and COW run inside the #PF handler with IF = 0.
- Synchronous TLB shootdown on vector 253, which waits for acknowledgements from every other CPU. During the `tlb_lock` spin wait, TPR is raised to `0xE0` (raising threshold to priority class 14; vector 253 in priority class 15 is the sole registered maskable APIC interrupt vector above `0xE0`; TPR masks priority classes 0..13 without masking CPU hardware exceptions or NMIs) with `sti` to break deadlock cycles, while physical frame freeing (`vmo_destroy`/`pmm_free`) is deferred until shootdown returns.

### SMP and NUMA
- Affinity is a placement constraint.
- Placement and work stealing are ordered by SLIT distance, a topology-relative metric (default 10/20).
- Threads migrate; no page migration exists. `pmm_alloc_node` ignores the node argument.

## 4. Determination Summary

The full reasoning is in the canonical report.

| Question | Verdict |
| :--- | :--- |
| Soft real-time | **PARTIAL / LIMITED.** Latency-oriented mechanisms exist; no bound is claimed. |
| Hard real-time | **NO / UNSUPPORTED.** No formal analysis exists, and source shows many unbounded paths. |
| Deadline scheduling | **NO / UNSUPPORTED**, architecturally extensible through ADR-0018's class model. |
