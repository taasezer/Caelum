# ADR 0019: Real-Time Model

## 1. Status
**Accepted** (Phase 50). Revised during the Phase 50 final source-consistency audit.

## 2. Context
[`Phases.md`](../Phases.md) Phase 50 asks whether Caelum supports soft real-time, hard real-time, and deadline scheduling, under the rule *"No hard guarantees without formal analysis."*

This ADR records what the current kernel supports. It does not design a future RT implementation. The source facts are recorded in [`docs/phases/PHASE-050-report.md`](../docs/phases/PHASE-050-report.md).

## 3. Relevant Source Facts (summary)
- **Scheduler classes:** NORMAL is proportional fair-share by `vruntime`. BACKGROUND is FIFO and always yields to NORMAL.
- **Weights:** default 1024, range [1, 65536]. `Δv = max(1, Δexec_tsc × 1024 / w)`.
- **Fixed defaults:** class and weight are always NORMAL/1024 at creation. No public setter and no ABI exists.
- **Preemption:** involuntary preemption at periodic LAPIC ticks. Reschedule IPIs trigger an evaluation under the same rules. Voluntary yields always switch.
- **Interrupt state:** syscalls, exceptions, and interrupt handlers run entirely with IF = 0.
- **Timer:** uncalibrated periodic tick; no one-shot or high-resolution event source.
- **Locks:** ticket spinlocks and rwlocks with no priority inheritance or ceiling mechanism. No sleeping locks, and no blocked thread state is ever entered.
- **IPC:** non-blocking (`ERR_WOULD_BLOCK`), bounded by `MAX_IPC_MSG_SIZE = 4096` bytes.
- **Memory:** linear PMM scan, demand paging and COW in the #PF handler, synchronous TLB shootdown.
- **NUMA:** SLIT distance is a relative locality metric. Threads migrate; pages never migrate.

## 4. Alternatives Considered
1. **Dual-kernel / co-kernel RT executive:** strong RT isolation, at the cost of a second execution environment and driver/ABI boundary.
2. **Fully preemptible kernel with sleeping, priority-inheriting locks:** better latency bounds, but needs a broad synchronization redesign whose throughput and complexity costs have not been evaluated for Caelum. Formal analysis would still be needed before any hard claim.
3. **General-purpose preemptive kernel with best-effort latency-oriented mechanisms:** matches the current source. **Selected.**

## 5. Decision

### 5.1 Selected current model
Caelum is a general-purpose preemptive kernel with best-effort, latency-oriented scheduling mechanisms.

### 5.2 Soft real-time: PARTIAL / LIMITED
- **Current scheduling guarantees:**
  - NORMAL is selected before BACKGROUND on each CPU. This is relative class ordering, not an RT priority.
  - Runnable NORMAL threads advance `vruntime` monotonically (`Δv ≥ 1`), but Caelum provides no formal starvation-freedom or worst-case waiting-time guarantee under dynamic weights, sleep/wake re-weighting, load-balancing, or thread creation.
  - Migration preserves `vruntime` debt.
  - Affinity masks are enforced.
- **Current latency-oriented mechanisms (biases, not guarantees):**
  - periodic tick preemption;
  - weighted proportional share;
  - the enqueue lag-credit floor (`latency_bonus`);
  - reschedule IPIs;
  - affinity and NUMA preference used as placement constraints. These do not isolate a core.
- **What is not provided:** no latency or response-time bound of any kind.

### 5.3 Hard real-time: NO / UNSUPPORTED
- There is no formal analysis and no claim of a hard-RT proof.
- **Definition used:** a hard real-time contract requires that specified deadlines be met under the defined workload and system assumptions. A missed deadline violates the contract.
- Source shows these unbounded paths:
  - Hardware interrupt masking (`IF = 0`) prevents delivery of maskable external interrupts/IPIs until IF is re-enabled; without formal timing analysis, resulting dispatch latency is not formally bounded (syscalls in full via FMASK, exception and #PF handlers in full, spinlock irqsave regions, serial output);
  - Unbounded and data-dependent algorithmic execution times violating hard-RT even if IF = 1 (linear PMM bitmap scan, O(N) vruntime runqueue insertion, VMA list traversals, IPC message copy under lock bounded by `MAX_IPC_MSG_SIZE = 4096`, unpaced serial output);
  - unbounded blocking and priority inversion on spinlocks;
  - unbounded remote-CPU synchronization;
  - memory-management latency (demand paging, COW, page-table allocation, synchronous reclaim/OOM);
  - an uncalibrated periodic timer;
  - unanalyzed scheduler execution time;
  - unmodeled platform interference.

### 5.4 Deadline scheduling: NO / UNSUPPORTED (architecturally extensible)
- There are no deadline fields, no deadline queue, no admission test, no timed release, and no ABI.
- ADR-0018's class architecture permits a future class ordered above NORMAL.
- **No interface, data layout, syscall, or ABI is committed.**

## 6. Explicit Non-Guarantees
- No proven WCET for any kernel path.
- No dispatch-latency or response-time bound.
- No deadline satisfaction.
- No bound on priority inversion or lock blocking.
- The tick period is uncalibrated and platform-dependent.
- Caelum is **not validated or claimed** for safety-critical or hard-real-time use.

## 7. Future Architectural Constraints
These constrain any future work. None is a commitment to a specific implementation.

- **REQUIRED FOR A FUTURE HARD-RT CLAIM:**
  - bounded interrupt-disabled and non-preemptible regions;
  - bounded blocking and resource contention;
  - bounded or controlled memory-management latency on RT paths;
  - bounded TLB and remote-CPU synchronization;
  - analyzable scheduler, interrupt, and exception paths;
  - bounded or characterized device, firmware, and hardware interference;
  - WCET analysis;
  - schedulability / response-time analysis appropriate to the chosen model.
- **LIKELY ARCHITECTURAL DEPENDENCIES:**
  - a calibrated timer and a one-shot / high-resolution event source (Phases 55–57);
  - admission control for any RT or deadline class;
  - a capability-authorized real-time scheduling privilege for any class allowed to starve NORMAL;
  - a memory residency / page pinning mechanism.

  The exact form of each is **not currently decided**.
- **POSSIBLE IMPLEMENTATION OPTIONS (examples only):** priority inheritance or ceiling protocols, lock-free structures, bounded-time allocators (buddy, TLSF), CPU partitioning, deferred or batched TLB invalidation.
- **No Linux-specific API or ABI is adopted.** No syscall or capability name is defined by this ADR.

## 8. Consequences
- **Phase 50 production source changes:** solely resolved the confirmed SMP TLB-shootdown deadlock defect (`kernel/core/tlb.c`, `kernel/core/vmm.c`, `kernel/arch/x86_64/smp.c`, `kernel/arch/x86_64/smp.h`; Phase 50 report §12, §13). No feature code, RT classes, or new ABIs were added.
- **Resolved defect:** the latent SMP TLB-shootdown deadlock hazard was confirmed and permanently resolved by unmasking vector 253 via Local APIC TPR (`0xE0`, raising threshold to priority class 14) + `sti` during the `tlb_lock` spin wait (Vector 253 in priority class 15 is the sole registered maskable APIC interrupt vector above the `0xE0` threshold; TPR filtering applies to maskable APIC priority classes and does not mask CPU hardware exceptions or NMIs), removing `kernel_print` from `tlb_shootdown_handler`, and releasing `space->lock` prior to `tlb_shootdown()` in all VMM and fault paths while deferring physical frame reclamation (`vmo_destroy`/`pmm_free`) until after `tlb_shootdown()` returns.
- **Phase 51** will measure scheduler behavior; this ADR claims no measured latencies.
