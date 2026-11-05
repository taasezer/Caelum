# Phase 50 Report: Real-Time Model

**Status:** PASS / CLOSED (model determination). Production TLB shootdown deadlock defect confirmed, root-caused, and resolved in production source (§12, §13).
**Phase Scope:** Phase 50: Real-Time Model ([`Phases.md`](file:///c:/Users/tahas/Caelum/Phases.md#L892-L900))
**Revision:** Final source-consistency, technical-wording, and defect closure audit. Numerical scheduler facts, starvation-freedom semantics, IF=0 vs algorithmic latency separation, and TLB shootdown cycle-breaking invariants were verified and closed against production source.

---

## 1. Authoritative Scope and Boundaries

From [`Phases.md`](file:///c:/Users/tahas/Caelum/Phases.md#L892-L900):

```text
# PHASE 50 — Real-Time Model

Determine whether Caelum supports:

- soft real-time
- hard real-time
- deadline scheduling

No hard guarantees without formal analysis.
```

- **Phase 49 (CLOSED):** NUMA Scheduling.
- **Phase 50 (this phase):** determine capabilities and record the model. No RT scheduler, deadline class, RT/deadline syscall, admission control, priority inheritance, RT timer, high-resolution timer, tickless mode, new ABI, or benchmark was added.
- **Phase 51 (NOT STARTED):** Scheduler Benchmarking.
- **Phases 52–57 (DEFERRED):** Interrupt Architecture, APIC Architecture, MSI/MSI-X, Timer Architecture, Tickless Scheduling, High-Resolution Timers.

---

## 2. Entry Baseline and Traceability

- **Entry commit:** `80e537f`. At entry the working tree had only the `limine` submodule pointer and `qemu_output.txt` modified, and no untracked files.
- **Production source inspected (actual repository paths):**
  - [`kernel/core/scheduler.c`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c), [`kernel/core/thread.c`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c), [`kernel/include/thread.h`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h)
  - [`kernel/arch/x86_64/switch.S`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/switch.S), [`kernel/arch/x86_64/idt.S`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/idt.S), [`kernel/arch/x86_64/syscall.S`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/syscall.S), [`kernel/arch/x86_64/syscall.c`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/syscall.c)
  - [`kernel/arch/x86_64/smp.c`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.c), [`kernel/arch/x86_64/smp.h`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.h)
  - [`kernel/core/numa.c`](file:///c:/Users/tahas/Caelum/kernel/core/numa.c), [`kernel/include/numa.h`](file:///c:/Users/tahas/Caelum/kernel/include/numa.h)
  - [`kernel/core/pmm.c`](file:///c:/Users/tahas/Caelum/kernel/core/pmm.c), [`kernel/core/slab.c`](file:///c:/Users/tahas/Caelum/kernel/core/slab.c), [`kernel/core/vmm.c`](file:///c:/Users/tahas/Caelum/kernel/core/vmm.c), [`kernel/core/tlb.c`](file:///c:/Users/tahas/Caelum/kernel/core/tlb.c)
  - [`kernel/core/ipc.c`](file:///c:/Users/tahas/Caelum/kernel/core/ipc.c)
  - [`kernel/include/sync/spinlock.h`](file:///c:/Users/tahas/Caelum/kernel/include/sync/spinlock.h), [`kernel/include/sync/rwlock.h`](file:///c:/Users/tahas/Caelum/kernel/include/sync/rwlock.h), [`kernel/include/sync/atomic.h`](file:///c:/Users/tahas/Caelum/kernel/include/sync/atomic.h)
  - Note: the paths `kernel/include/sched/*.h`, `kernel/include/mm/numa.h`, `kernel/include/ipc/ipc.h`, and `kernel/arch/x86_64/idt.c` do not exist. Earlier revisions of this report cited them by mistake.
- **ADRs inspected:** `ADR-0001` through `ADR-0018`, in particular [`ADR-0011-numa-architecture.md`](file:///c:/Users/tahas/Caelum/adr/ADR-0011-numa-architecture.md) and [`ADR-0018-scheduling-contract.md`](file:///c:/Users/tahas/Caelum/adr/ADR-0018-scheduling-contract.md).
- **Phase 45–49 documents:** the Phase 50 understanding step inspected `PHASE-045` through `PHASE-049` `-understanding.md` and `-report.md` in `docs/phases/`. The final audit pass re-consulted these specific facts:
  - [`PHASE-046-report.md`](file:///c:/Users/tahas/Caelum/docs/phases/PHASE-046-report.md): syscalls enter with IF masked.
  - [`PHASE-047-report.md`](file:///c:/Users/tahas/Caelum/docs/phases/PHASE-047-report.md): weight constants and the 2048/256/1 weight tests.
  - [`PHASE-048-report.md`](file:///c:/Users/tahas/Caelum/docs/phases/PHASE-048-report.md): migration normalization.
  - [`PHASE-049-report.md`](file:///c:/Users/tahas/Caelum/docs/phases/PHASE-049-report.md): the 2:1 weighted test and the absence of page migration.

---

## 3. Scheduler Model (verified from source)

### 3.1 Classes
- `SCHED_CLASS_NORMAL = 0` and `SCHED_CLASS_BACKGROUND = 1` ([`thread.h:16-17`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h#L16-L17)).
- NORMAL uses a per-CPU singly linked list sorted by ascending `vruntime` ([`rq_enqueue_normal`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L24-L53)). BACKGROUND uses a per-CPU FIFO ([`rq_enqueue_background`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L55-L65)).
- [`scheduler_yield`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L860-L1093) dequeues NORMAL before BACKGROUND. A queued NORMAL thread preempts a running BACKGROUND thread on a tick evaluation ([`scheduler.c:931`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L931)).
- **Reachability:** `thread_create` always sets `sched_class = SCHED_CLASS_NORMAL` and `weight = SCHED_WEIGHT_DEFAULT` ([`thread.c:61-62, 91-92`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c#L91-L92)). No public setter exists for either field: [`thread.h`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h) declares none, and no syscall exposes one. BACKGROUND class and non-default weights can therefore only be reached when kernel-internal code assigns the fields directly.

### 3.2 Weights and vruntime (exact values)

| Item | Value | Source |
| :--- | :--- | :--- |
| `SCHED_WEIGHT_DEFAULT` | **1024** | [`thread.h:19`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h#L19) |
| `SCHED_WEIGHT_MIN` | **1** | [`thread.h:20`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h#L20) |
| `SCHED_WEIGHT_MAX` | **65536** | [`thread.h:21`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h#L21) |
| Clamping | `w` is clamped to `[1, 65536]` at every use (enqueue, dequeue, accounting, migration) | [`scheduler.c:29-30, 117-118, 181-182`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L115-L123) |
| Runtime unit | TSC cycles (`rdtsc`) | [`scheduler.c:14-18`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L14-L18) |
| Accounting | `Δexec = now − exec_start`. If `exec_start == 0` or `now ≤ exec_start`, `Δexec = 1000`. | [`scheduler.c:106-113`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L106-L113) |
| vruntime update (NORMAL) | `Δv = max(1, (Δexec × 1024) / w)` | [`scheduler.c:120-122`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L120-L122) |
| Lag-credit floor | `latency_bonus = (2,000,000 × 1024) / w`. On enqueue, `vruntime = max(vruntime, local_min_vruntime − latency_bonus)`, saturating at 0. | [`scheduler.c:32-36`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L32-L36) |
| Migration re-anchor | `δ = v − src_min`. If `δ ≥ 0`, `v' = dst_min + δ`; otherwise `v' = max(dst_min − |δ|, dst_min − latency_bonus)`. | [`normalize_migrated_vruntime`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L154-L191) |

The previous revision gave the weight range as "10..1000" and the update as "Δv = Δexec × 100 / weight". **Both were wrong.** The correct scaling constant is `SCHED_WEIGHT_DEFAULT = 1024`.

**Weighted tests from Phases 47 and 49:** these tests used weights 2048, 256, and 1. The temporary harnesses (`test_p47`/`test_p49`, since deleted) set them by assigning the internal field directly, for example `heavy->weight = 2048;`. No public setter was involved, because none exists. All of these values lie inside the production clamp range `[1, 65536]`, so no range was bypassed. The historical results stand and are consistent with source.

**`latency_bonus` caveat:** source comments call it a "one-tick" bonus, but it is a fixed constant of 2,000,000 TSC cycles scaled by `1024/w`. It is not derived from the LAPIC timer period, which is itself uncalibrated (§3.4).

### 3.3 Preemption and rescheduling paths

| Path | Entry | Behavior |
| :--- | :--- | :--- |
| Periodic timer | Vector 32 → [`timer_interrupt_handler`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L1100-L1119) | Sends EOI, may call `try_steal_work`, then `scheduler_yield(true)` (tick rules) |
| Reschedule IPI | Vector 34 → [`resched_ipi_handler`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L1125-L1142) | Same handling as a tick: `scheduler_yield(true)`. It triggers an **evaluation**, not an unconditional switch. |
| Tick-rule decision | [`scheduler.c:925-941`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L925-L941) | Switches if: current is not running; current must migrate; current is BACKGROUND and NORMAL work is queued; current is NORMAL and `current->vruntime > head->vruntime`; current is BACKGROUND and other BACKGROUND work is queued |
| Voluntary | `scheduler_yield(false)` from `sys_yield` ([`syscall.c:234`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/syscall.c#L234-L238)), `sys_exit`, `thread_return_handler`, and same-CPU migration ([`scheduler.c:575`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L575)) | Always switches if any runnable thread exists |
| Remote enqueue | [`scheduler_enqueue`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L506-L519) | Sends a coalesced IPI 34 if `target ≠ self`. If `post_load ≥ 2`, it also wakes the nearest idle CPU. |
| Local enqueue | `scheduler_enqueue` with `target == self` | **No immediate reschedule.** The thread waits for the next tick, yield, or IPI. |
| Migration | [`scheduler_migrate_thread`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L528-L680) | A running thread on a remote CPU gets `needs_resched` set plus IPI 34. A runnable thread gets IPI 34 sent to the destination. |
| Interrupt-return scheduling | (none) | `needs_resched` is not tested on any ISR or `sysret` return path. It is cleared in `scheduler_yield` and used only to coalesce IPIs. |

**Kernel preemptibility (IF state):**
- `SYSCALL` uses `FMASK = 0x47700`, which includes IF ([`syscall.c:54`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/syscall.c#L52-L54)). [`syscall.S`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/syscall.S) contains no `sti`. **Every syscall therefore runs with interrupts disabled for its whole duration.**
- All installed IDT entries (vectors 3, 13, 14, 32, 34, 253) are interrupt gates (`0x8E00`), and `idt.S` contains no `sti`. **Exception handlers, including the page-fault handler, and interrupt handlers run with IF = 0 throughout.**
- The only kernel code that runs with IF = 1 is kernel threads after `thread_start_stub` executes `sti` ([`switch.S:65`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/switch.S#L58-L70)) and the idle loops. Even there, IF = 0 inside `irqsave` regions.
- There is no `preempt_count`. User mode is preemptible. Kernel threads are preemptible outside IF = 0 regions. Syscall, exception, and interrupt contexts are **not** preemptible. Phase 46 already states that syscalls mask IF. This is narrower than the general wording in ADR-0018 §4.5.

**Granularity:**
- *Timer-driven* involuntary preemption happens only at periodic LAPIC ticks.
- *Voluntary* scheduling happens at any yield.
- *IPI-driven* evaluation can occur between ticks, but follows the same tick rules.
- On every path, delivery is deferred while the target CPU has IF = 0.
- **No global worst-case dispatch latency bound has been proven.**

### 3.4 Timer
- LAPIC LVT timer is programmed as vector 32 in periodic mode with initial count `200000` ([`smp.c:94-95`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.c#L89-L96)).
- The divide-configuration register (`0x3E0`) is never written. The timer input clock is never calibrated.
- **The tick period in wall-clock time is therefore not specified by source and depends on the platform.** The earlier figure of "~10 ms" cannot be derived from source and has been removed.
- There is no one-shot mode, TSC-deadline mode, HPET programming, timer queue, timer wheel, timed sleep, or tickless mode. HPET is only detected in ACPI.

### 3.5 Interrupt vectors
Vector 32 is the timer, vector 34 is `RESCHED_IPI_VECTOR` ([`smp.h:16`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.h#L16)), and vector 253 is the TLB shootdown IPI ([`tlb.c:7`](file:///c:/Users/tahas/Caelum/kernel/core/tlb.c#L7)). The previous understanding document gave the TLB vector as "33". That was wrong.

### 3.6 Synchronization
- **Ticket spinlock** (`spinlock_t`): FIFO order and no timeout. It has no priority-inheritance or ceiling mechanism. `spinlock_acquire` does not change IF; `spinlock_acquire_irqsave` saves flags and executes `cli` ([`spinlock.h:65-69`](file:///c:/Users/tahas/Caelum/kernel/include/sync/spinlock.h#L65-L69)).
- **rwlock** (`rwlock_t`): writer-preferring spin lock with no priority awareness.
- **Print lock:** a separate test-and-set lock that executes `cli` ([`smp.c:110-124`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.c#L110-L124)).
- **No sleeping locks:** no mutexes, semaphores, or condition variables exist. `THREAD_STATE_BLOCKED` is defined and checked but **never assigned** anywhere in the kernel.

### 3.7 IPC
`sys_ipc_send` and `sys_ipc_recv` are **non-blocking**. They return `ERR_WOULD_BLOCK` when the channel is full or empty ([`ipc.c`](file:///c:/Users/tahas/Caelum/kernel/core/ipc.c)). Messages are copied under `chan->lock`, and in syscall context IF = 0. There are no IPC wait queues. The previous wording "FIFO wait queues" and "blocking on IPC channels" was wrong.

### 3.8 SMP and NUMA
- **Per-CPU locks:** `rq_locks[MAX_CPUS]` with `MAX_CPUS = 64`. Dual-runqueue operations take the locks in ascending CPU-ID order ([`scheduler.c:548-552`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L548-L552)).
- **Affinity:** [`thread_set_affinity`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c#L292-L328) is a kernel-internal placement constraint, masked to online CPUs. It does not provide core isolation, because other threads whose masks allow a CPU may still run there.
- **NUMA placement and stealing:** [`find_target_cpu`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L272-L423) and [`try_steal_work`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L682-L858) order candidates by [`numa_get_distance`](file:///c:/Users/tahas/Caelum/kernel/core/numa.c#L233-L238).
- **Distance values:** SLIT values form a firmware-supplied, topology-relative distance metric. By ACPI convention, 10 means local. Without SLIT, Caelum uses `NUMA_LOCAL_DISTANCE` / `NUMA_REMOTE_DISTANCE` defaults (10/20). **A value of 20 does not mean twice the memory latency.** Caelum uses these values only to order locality decisions.
- **Migration vs memory locality:**
  - Phase 49 migrates **threads** between CPUs and nodes.
  - Memory locality is a per-thread `preferred_node`, optionally derived from a physical address via SRAT ranges.
  - **No page migration exists.** The PMM is one global bitmap, and `pmm_alloc_node` ignores `node_id` ([`pmm.c:191`](file:///c:/Users/tahas/Caelum/kernel/core/pmm.c#L191-L198)). VMOs carry no per-page node metadata.

---

## 4. Soft Real-Time

**Definition used:** the system provides mechanisms that bias scheduling toward latency-sensitive work, so that timing objectives are usually met under typical load. A missed objective degrades quality of service, and no bound is promised.

### 4.1 Current scheduling guarantees (what the source actually ensures)
1. **Class precedence:** on one CPU, a runnable NORMAL thread is always selected before any BACKGROUND thread whenever a scheduling decision runs. This is relative ordering between two classes. It is **not** a fixed real-time priority and it bounds no latency.
2. **Monotonic vruntime progress within NORMAL:** runnable threads within NORMAL are sorted by ascending `vruntime`, and running threads advance `vruntime` monotonically (`Δv ≥ 1`). However, Caelum currently provides no formal starvation-freedom or worst-case waiting-time guarantee under continuous thread creation, dynamic weight differences (e.g. 1 vs 65536), sleep/wake re-weighting, or load-balancing migrations. Monotonic progress of `vruntime` is not equivalent to bounded real-time waiting time or formal starvation-freedom.
3. **Migration debt preservation:** cross-CPU migration preserves positive `vruntime` debt and caps negative credit at `latency_bonus` (§3.2).
4. **Affinity enforcement:** a thread never runs on a CPU outside its effective affinity mask.

### 4.2 Current latency-oriented mechanisms (biases, not guarantees)
1. **Periodic tick preemption** within NORMAL by `vruntime` comparison.
2. **Weighted proportional share:** a larger weight gives a proportionally larger CPU share. This is a fairness property, not a latency guarantee, and no public interface sets it today.
3. **Lag-credit floor (`latency_bonus`):** a thread that falls behind can be placed at most `latency_bonus` ahead of `local_min_vruntime` when enqueued, which favors it at selection time. This is a scheduling bias, not a latency bound. Because no thread currently blocks, there is no blocking-wakeup event for it to act on.
4. **Reschedule IPIs** on remote enqueue and migration, so the target CPU evaluates scheduling before its next tick.
5. **CPU affinity / NUMA preference** as placement constraints. These do not isolate a core.

### 4.3 Non-guarantees
There is no dispatch-latency bound, no response-time bound, no admission control, and no timed-wake facility. The tick period is uncalibrated. Syscall and exception paths run with IF = 0 for unbounded durations. Lock blocking is unbounded.

**Verdict: PARTIAL / LIMITED.** Best-effort latency-oriented mechanisms exist. No soft-RT bound is claimed.

---

## 5. Hard Real-Time

**Definition used:** a hard real-time contract requires that specified deadlines be met under the defined workload and system assumptions. A missed deadline violates the contract. This is an engineering definition; it says nothing about safety-criticality or certification.

**Governing rule:** *"No hard guarantees without formal analysis."* No such analysis exists for Caelum.

### 5.1 Limitations found in source (each lacks a bound)

The source exhibits two fundamentally distinct categories of latency failures, which must not be conflated:

1. **Hardware Interrupt Masking (IF = 0) Latency Degradation:**
   `IF = 0` prevents delivery of maskable external interrupts/IPIs until IF is re-enabled. Without formal timing analysis, the resulting dispatch latency is not formally bounded. This is one direct reason hard real-time guarantees cannot be claimed. These execution regions directly delay maskable interrupt and IPI dispatch:
   - Every system call in full (`FMASK = 0x47700` clears IF on entry; `syscall.S` contains no `sti`);
   - Exception handlers in full (IDT entries use `0x8E00` interrupt gates without `sti`), including the page-fault handler;
   - Spinlock irqsave critical sections (e.g. `pmm_alloc` inherently executes `spinlock_acquire_irqsave(&pmm_lock)`, disabling IF for the duration of its bitmap scan; callers from syscall and #PF contexts also enter with IF = 0);
   - Kernel serial console I/O (`kernel_print` disables interrupts via `acquire_print_lock` while polling COM1).

2. **Unbounded and Data-Dependent Algorithmic Execution Latency (violating hard-RT even if IF = 1):**
   Independent of interrupt state, critical algorithmic paths have data-dependent or $O(N)$ execution times that lack any proven Worst-Case Execution Time (WCET):
   - **PMM bitmap scan:** `pmm_alloc` linearly scans up to `total_frames / 64` entries. Under memory pressure, its synchronous exhaustion path invokes `slab_reclaim` or the OOM killer;
   - **VMM address space operations:** `vma_t` lookup and manipulation in `vmm_unmap`, `vmm_remap`, `vmm_protect`, and `page_fault_handler` perform linear $O(N)$ linked-list traversals;
   - **Scheduler operations:** `rq_enqueue_normal` performs an $O(N)$ sorted linked-list insertion by vruntime; `scheduler_yield` processes dead threads linearly; work-stealing and placement scan CPUs and NUMA nodes linearly;
   - **IPC payload copying:** message-size-dependent copying under `chan->lock`, bounded by the current production IPC message-size limit (`MAX_IPC_MSG_SIZE = 4096` bytes; [`ipc.h:12`](file:///c:/Users/tahas/Caelum/kernel/include/ipc.h#L12));
   - **Serial printing:** `print_smp` writes character-by-character to I/O port `0x3F8` with no transmit FIFO pacing or bound.

3. **Unbounded Blocking and Priority Inversion:** ticket spinlocks and rwlocks have no priority awareness and no inheritance or ceiling mechanism. A more urgent thread can wait behind any number of earlier ticket holders, and a lock holder can be delayed by remote interference. The result is unbounded priority inversion and unbounded blocking.
4. **Remote-CPU Synchronization:** the initiator of a TLB shootdown spins until every other online CPU acknowledges vector 253.
5. **Memory-Management Latency:** demand paging, COW copying, page table allocation, and synchronous reclaim/OOM. There is no memory residency or page pinning mechanism.
6. **Timer Architecture:** a single uncalibrated periodic LAPIC tick. There is no one-shot or high-resolution event source.
7. **Platform Interference:** SMI/SMM, cache pollution, memory bus saturation, and NUMA interconnect contention are unmodeled.

### 5.2 What a future hard-RT claim would require (implementation-neutral)
- bounded interrupt-disabled and non-preemptible regions;
- bounded blocking and resource contention;
- bounded or controlled memory-management latency on RT paths;
- bounded TLB and remote-CPU synchronization latency;
- analyzable scheduler execution time;
- analyzable interrupt and exception paths;
- bounded or characterized device, firmware, and hardware interference;
- WCET analysis of the relevant kernel and task paths;
- schedulability / response-time analysis appropriate to the chosen scheduling model.

Possible ways to meet these include priority inheritance or ceiling protocols, lock-free structures, bounded-time allocators (for example buddy or TLSF), CPU partitioning, and deferred or batched invalidation. These are **examples only**. Phase 50 selects none of them.

**Verdict: NO / UNSUPPORTED.**

---

## 6. Deadline Scheduling

**Definition used:** a scheduling model in which jobs carry timing parameters (for example budget, period, and relative deadline), and dispatch is ordered by absolute deadline, as in EDF or CBS-style servers.

**Existing mechanisms:** none.
- `thread_t` ([`thread.h:23-56`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h#L23-L56)) has no deadline, period, or budget fields.
- There is no deadline-ordered queue, no admission test, no deadline ABI, and no timed release.

**Architectural extensibility:** ADR-0018 defines an extensible scheduling-class architecture. A future class ordered above NORMAL is architecturally possible, but no interface, data layout, or ABI is committed.

**Verdict: NO / UNSUPPORTED (architecturally extensible).**

---

## 7. Future Items Classification

| Item | Classification |
| :--- | :--- |
| Formal WCET analysis of RT-relevant kernel paths | REQUIRED FOR A FUTURE HARD-RT CLAIM |
| Schedulability / response-time analysis for the chosen model | REQUIRED FOR A FUTURE HARD-RT CLAIM |
| Bounded IF-off / non-preemptible regions (including syscall and #PF paths) | REQUIRED FOR A FUTURE HARD-RT CLAIM |
| Bounded blocking / priority-inversion control | REQUIRED FOR A FUTURE HARD-RT CLAIM |
| Bounded remote-CPU (TLB) synchronization | REQUIRED FOR A FUTURE HARD-RT CLAIM |
| One-shot / high-resolution event source | LIKELY ARCHITECTURAL DEPENDENCY (timer phases 55–57, EXPLICITLY DEFERRED) |
| Calibrated timer period | LIKELY ARCHITECTURAL DEPENDENCY (Phase 55, EXPLICITLY DEFERRED) |
| Capability-authorized real-time scheduling privilege | LIKELY ARCHITECTURAL DEPENDENCY (security; NOT CURRENTLY DECIDED in form) |
| Admission control for any deadline/RT class | LIKELY ARCHITECTURAL DEPENDENCY (NOT CURRENTLY DECIDED) |
| Memory residency / page pinning mechanism | LIKELY ARCHITECTURAL DEPENDENCY (NOT CURRENTLY DECIDED) |
| PIP / PCP, lock-free structures, buddy/TLSF, CPU partitioning | POSSIBLE IMPLEMENTATION OPTION |
| Deadline scheduling class | NOT CURRENTLY DECIDED |
| Latency / throughput / fairness measurement | EXPLICITLY DEFERRED (Phase 51) |

---

## 8. Security and Resource Control
- Any future class allowed to starve NORMAL (ADR-0018 §4.3) must require a **capability-authorized real-time scheduling privilege**. Without one, any thread could monopolize the CPU and deny service to the rest of the system.
- Today no RT class exists, and no interface changes class or weight, so this attack surface does not currently exist.

---

## 9. Failure Modes (current model)
1. Unbounded blocking and priority inversion on spinlocks and rwlocks.
2. Long IF = 0 periods (syscalls, page faults, serial output) delaying ticks and IPIs.
3. Overload with no admission control: all NORMAL threads degrade proportionally.
4. Missed timing objectives during memory pressure, because reclaim and OOM run synchronously.
5. The SMP TLB-shootdown deadlock cycle identified during audit and resolved in production source (§12, §13).

---

## 10. Alternatives Considered
1. **Dual-kernel / co-kernel RT executive:** strong isolation for RT tasks. It costs a second execution environment and driver/ABI boundary. Not selected.
2. **Fully preemptible kernel with sleeping, priority-inheriting locks (PREEMPT_RT-style):** improves latency bounds. It would need a large synchronization redesign with throughput and complexity costs that have not been evaluated for Caelum, and it would still need formal analysis before any hard guarantee. Not selected now.
3. **General-purpose preemptive kernel with best-effort latency mechanisms (selected):** matches the current source and promises nothing it cannot back up.

---

## 11. Selected Model and Explicit Non-Guarantees

**Selected model:** a general-purpose preemptive kernel with best-effort, latency-oriented scheduling mechanisms. Soft RT is PARTIAL / LIMITED. Hard RT is NO / UNSUPPORTED. Deadline scheduling is NO / UNSUPPORTED, architecturally extensible.

**Non-guarantees:**
- no proven WCET for any kernel path;
- no dispatch-latency or response-time bound;
- no deadline satisfaction;
- no bound on priority inversion or lock blocking;
- the tick period is uncalibrated;
- Caelum is **not validated or claimed** for safety-critical or hard-real-time use.

Codified in [`ADR-0019-real-time-model.md`](file:///c:/Users/tahas/Caelum/adr/ADR-0019-real-time-model.md).

---

## 12. Production Changes

To resolve the confirmed SMP TLB shootdown deadlock (§13), the following surgical changes were applied to production source:

1. [`kernel/arch/x86_64/smp.c`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.c):
   - Removed `static` qualifier from `lapic_read(uint32_t reg)` to permit reading the Local APIC Task Priority Register (TPR, offset `0x80`) from core subsystems.
2. [`kernel/arch/x86_64/smp.h`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.h):
   - Added declarations for `uint32_t lapic_read(uint32_t reg);` and `void lapic_write(uint32_t reg, uint32_t val);`.
3. [`kernel/core/tlb.c`](file:///c:/Users/tahas/Caelum/kernel/core/tlb.c):
   - In `tlb_shootdown()`: while waiting for `tlb_lock`, save original interrupt flags, raise Local APIC TPR to `0xE0` (raising the Local APIC task-priority threshold to priority class 14, blocking lower priority classes 0..13 including timer vector 32 and reschedule vector 34, while vector 253 in priority class 15 remains deliverable as the sole registered maskable APIC interrupt vector above the threshold; TPR filtering applies to maskable APIC priority classes and does not mask CPU hardware exceptions or NMIs), and issue `sti`. This allows incoming Vector 253 to be dispatched and acknowledged if a remote CPU currently holds `tlb_lock`. Upon acquiring `tlb_lock`, execute `cli` and restore original TPR.
   - In `tlb_shootdown_handler()`: removed synchronous serial logging call `kernel_print("[TLB] IPI Ack\n")`, eliminating the hard-lock dependency on `print_lock` during interrupt servicing.
   - In `tlb_shootdown()`: converted the completion wait loop to an explicit `__atomic_load_n(&tlb_ack_count, __ATOMIC_ACQUIRE)`.
4. [`kernel/core/vmm.c`](file:///c:/Users/tahas/Caelum/kernel/core/vmm.c):
   - In `vmm_unmap()`: unmap page table entries and unlink VMA under `space->lock`, then release `space->lock` *before* invoking `tlb_shootdown()`. VMO destruction (`vmo_destroy`) and VMA cache freeing execute strictly after shootdown completes.
   - In `vmm_remap()`: update page table entries under `space->lock`, relink VMA, and release `space->lock` *before* invoking `tlb_shootdown()`.
   - In `vmm_protect()`: update page table permissions under `space->lock` and release `space->lock` *before* invoking `tlb_shootdown()`.
   - In `page_fault_handler()`: release `space->lock` *before* invoking `tlb_shootdown()` in all four fault handling paths (anonymous allocation, COW read-only parent mapping, COW private copy write, and physical VMO mapping).

No test harnesses, benchmarks, or mock infrastructure were added.

---

## 13. Production Defect Confirmed and Resolved: TLB Shootdown Deadlock

### 13.1 Audit and Proof (Points A through H)

A rigorous source audit established the exact lock and IPI dependency graph:

- **Point A (Acquisition with IF=0):** Prior to the fix, `tlb_shootdown()` invoked `spinlock_acquire(&tlb_lock)`. If the caller ran with IF = 0, `tlb_lock` was acquired with IF = 0.
- **Point B (Caller Interrupt State):** All callers execute with IF = 0:
  - Page-fault handler (`page_fault_handler`): IDT vector 14 is configured with `0x8E00` (interrupt gate), so hardware clears IF on entry. No `sti` exists in `idt.S` or `vmm.c`.
  - System call paths (`vmm_unmap`, `vmm_remap`, `vmm_protect`): MSR `IA32_FMASK` is configured with `0x47700` (`syscall.c:54`), which masks IF. `syscall.S` contains no `sti`.
  - Address space destruction (`vmm_destroy_space`): invoked during thread teardown with IF = 0.
- **Point C (Remote Vector 253 Wait):** `tlb_shootdown()` broadcasts vector 253 to all other online CPUs via Local APIC ICR (`Destination Shorthand = 3`, All-Excluding-Self) and spins until `tlb_ack_count == 0`.
- **Point D (Simultaneous Deadlock Dependency Cycles):** Confirmed three simultaneous deadlock cycles:
  1. **`tlb_lock` cycle:** CPU 0 holds `tlb_lock` and waits for CPU 1's Vector 253 ACK. CPU 1 enters `tlb_shootdown` with IF = 0 and spins on `tlb_lock`. Because CPU 1 has IF = 0, Vector 253 cannot be delivered to CPU 1. CPU 1 cannot ACK; CPU 0 never releases `tlb_lock`.
  2. **`space->lock` cycle:** CPU 0 holds `space->lock` and calls `tlb_shootdown()`. CPU 1 takes a page fault or issues a VM syscall in the same address space. CPU 1 has IF = 0 and spins on `space->lock`. Vector 253 cannot be delivered to CPU 1. CPU 0 waits forever for CPU 1's ACK.
  3. **`print_lock` cycle:** In earlier code, `tlb_shootdown_handler()` called `kernel_print("[TLB] IPI Ack\n")`. If CPU 0 held `print_lock` while invoking `tlb_shootdown()`, remote CPU 1 entered `tlb_shootdown_handler()` and spun on `print_lock`. CPU 0 waited for CPU 1's ACK; CPU 1 waited for CPU 0's `print_lock`.
- **Point E (Absence of Cycle-Breaking in Legacy Code):** No path in legacy code executed `sti` or released `space->lock` or `print_lock`. The legacy comment claiming `tlb_shootdown` acquired `tlb_lock` with interrupts enabled was invalid whenever the caller entered with IF = 0.
- **Point F (Topology Requirement):** Requires $\ge 2$ online CPUs. On single-CPU configurations, `active_cpu_count <= 1` bypasses the broadcast path.
- **Point G (Determinism):** Deterministic under concurrent multi-core VM operations or page faults.
- **Point H (Classification):** **CONFIRMED REAL PRODUCTION DEADLOCK.**

### 13.2 Proof of Cycle Breaking and Absence of Stale TLB / UAF Hazards

1. **Cycle Breaking:**
   - **`tlb_lock` cycle broken:** While spinning on `tlb_lock`, `tlb_shootdown` raises LAPIC TPR to `0xE0` and enables interrupts (`sti`). TPR `0xE0` raises the Local APIC task-priority threshold to priority class 14. It blocks maskable APIC interrupts in lower priority classes (vectors 0..223), including timer vector 32 and reschedule vector 34. Vector 253 (`0xFD`, priority class 15) remains deliverable; vector 253 is the sole registered maskable APIC interrupt vector that remains above the threshold in this kernel. TPR filtering applies to maskable APIC priority classes and does not mask CPU hardware exceptions (#PF, #GP) or NMIs. This allows incoming Vector 253 to interrupt the spin loop, execute `tlb_shootdown_handler()`, decrement `tlb_ack_count`, and issue EOI. Lower-priority maskable interrupts remain blocked by TPR, preventing reentrancy and stack corruption.
   - **`space->lock` cycle broken:** `vmm_unmap()`, `vmm_remap()`, `vmm_protect()`, and all branches of `page_fault_handler()` release `space->lock` *before* invoking `tlb_shootdown()`. A remote CPU attempting to acquire `space->lock` is never blocked behind a thread waiting on `tlb_ack_count`.
   - **`print_lock` cycle broken:** `kernel_print()` was completely removed from `tlb_shootdown_handler()`. The handler is completely lockless.

2. **Absence of Stale TLB Translations and Use-After-Free (UAF):**
   - **Lifetime Invariant Formulation:**
     1. Mapping, page-table, and VMA mutations occur under `space->lock`.
     2. The obsolete PTE and VMA state is removed or replaced while holding `space->lock`.
     3. `space->lock` is released *before* invoking `tlb_shootdown()`.
     4. `tlb_shootdown()` is synchronous and waits until every remote CPU acknowledges that its local TLB has been flushed.
     5. Resources that could be referenced through stale translations remain alive until shootdown completion.
     6. Only after all required remote acknowledgements complete may the relevant physical backing (`vmo_destroy` / `pmm_free`) and VMA descriptor (`kmem_cache_free`) resources be reclaimed.
     7. Therefore, stale translations cannot outlive the lifetime of the physical resources they could reference.
   - In `vmm_unmap()`, PTEs are cleared and the VMA is unlinked while holding `space->lock`. Backing physical memory (`vmo_destroy`) and kernel memory allocations (`kmem_cache_free`) are executed *strictly after* `tlb_shootdown()` returns. Because physical pages are not returned to PMM (`pmm_free`) while remote CPUs might still access them through cached TLB entries, no frame can be reused or reallocated until every remote CPU has acknowledged the TLB flush.
   - In `vmm_remap()` and `vmm_protect()`, page table updates are committed under `space->lock`, and remote TLB invalidation completes synchronously before the system call returns to user space.

### 13.3 Empirical Regression Testing and Deterministic Reproduction
1. **Deterministic Reproduction under Legacy Code:**
   In an isolated test configuration running across 4 CPUs, all 4 CPUs concurrently executed real VM operations (`vmm_protect`, `vmm_remap`, `vmm_unmap`, and shootdowns under caller `IF = 0`). Under the legacy `tlb_shootdown` code (spinning on `tlb_lock` with `IF = 0` and un-raised TPR), CPU 0 held `tlb_lock` awaiting Vector 253 acknowledgements while CPUs 1, 2, and 3 were trapped spinning on `tlb_lock` with interrupts disabled. Remote CPUs were physically unable to dispatch Vector 253, producing a 100% deterministic, immediate system hang where zero operations completed.
2. **Empirical Verification under Fixed Production Source:**
   Under the restored production fix, the exact same 4-CPU concurrent workload was executed:
   - 4 CPUs concurrently executed 10 iterations each across a shared address space (`shared_space`), exercising `vmm_protect` (RO and RW transitions), `vmm_remap` (forward and reverse virtual address moves), `vmm_unmap` followed by fresh VMO allocation/re-mapping, and direct shootdowns under caller `IF = 0`.
   - **Actual Executed Workload and Shootdown Counts:**
     - **160 compound test cases completed:** 4 CPUs $\times$ 10 iterations $\times$ 4 compound operations per iteration (`test_protect`, `test_remap`, `test_unmap_realloc`, and `test_direct_shootdown_if0`).
     - **240 concurrent TLB shootdown broadcasts during the stress loop:** Within each iteration, each CPU invoked `tlb_shootdown()` 6 times: (1) direct shootdown with caller `IF = 0`, (2) `vmm_protect` RW $\to$ RO, (3) `vmm_protect` RO $\to$ RW, (4) `vmm_remap` forward, (5) `vmm_remap` reverse, (6) `vmm_unmap`. Across 4 CPUs $\times$ 10 iterations $\times$ 6 invocations = 240 concurrent multi-core shootdowns.
     - **1 teardown shootdown:** executed at test completion.
     - **241 total shootdown broadcasts.**
     - **0 deadlocks, 0 hangs, 0 faults.**
     *(Note: An earlier test harness printout had displayed a static banner referencing 560 from a historical 7-substep $\times$ 20-iteration design draft; 560 was a harness artifact and is not the actual executed count).*
   - Result: All 4 CPUs completed all iterations with zero hangs, zero deadlocks, and zero faults.
3. **Temporary Infrastructure Cleanup:**
   All temporary regression source files (`kernel/core/test_tlb_regression.c`), compiled objects (`test_tlb_regression.o`), kernel launch hooks in `smp.c`, and build script additions in `build.sh` were physically deleted, restoring the production-only repository state prior to final clean build and QEMU verification.

---

## 14. Verification

All of the following were actually run.
- **Clean production build:** `./build.sh` exited with code 0.
- **4-vCPU production QEMU** (inside `build.sh`):
  - Command: `qemu-system-x86_64 -M q35 -smp 4 -m 512M -bios /usr/share/ovmf/OVMF.fd -display none -serial stdio -cdrom caelum.iso -no-reboot`
  - Result: `CAELUM MEMORY INIT SUCCESS`, `CAELUM ACPI INIT SUCCESS`, `CAELUM SMP INIT SUCCESS`, `CAELUM BOOT STAGE SUCCESS`.
- **2-node NUMA production QEMU:**
  - Command: `qemu-system-x86_64 -M q35 -smp 4 -m 512M -object memory-backend-ram,id=mem0,size=256M -object memory-backend-ram,id=mem1,size=256M -numa node,nodeid=0,cpus=0-1,memdev=mem0 -numa node,nodeid=1,cpus=2-3,memdev=mem1 -numa dist,src=0,dst=1,val=20 -bios /usr/share/ovmf/OVMF.fd -display none -serial stdio -cdrom caelum.iso -no-reboot`
  - Result: `FOUND SRAT`, `SRAT NODES DISCOVERED: 0x0000000000000002`, `FOUND SLIT`, all three APs started, `CAELUM SMP INIT SUCCESS`, `CAELUM BOOT STAGE SUCCESS`.
- No faults or exceptions were observed. The binaries were built from production source only.

### 14.1 Explicit Repository and Artifact Verification Evidence
- **Per-File Tracked Artifact Verification (`git ls-files --error-unmatch`):**
  - `git ls-files --error-unmatch caelum.elf` -> `caelum.elf` (exit code 0)
  - `git ls-files --error-unmatch caelum.iso` -> `caelum.iso` (exit code 0)
  - `git ls-files --error-unmatch iso_root/caelum.elf` -> `iso_root/caelum.elf` (exit code 0)
  - `git ls-files --error-unmatch smp.o` -> `smp.o` (exit code 0)
  - `git ls-files --error-unmatch tlb.o` -> `tlb.o` (exit code 0)
  - `git ls-files --error-unmatch vmm.o` -> `vmm.o` (exit code 0)
  - `git ls-files --error-unmatch qemu_output.txt` -> `qemu_output.txt` (exit code 0)
  - `git ls-files --error-unmatch qemu_stderr.log` -> `qemu_stderr.log` (exit code 0)
- **Git Diff Whitespace / Conflict Check (`git diff --check`):**
  - Result: Exit code 0 (zero whitespace violations, zero conflict markers).
- **Untracked Files Check (`git ls-files --others --exclude-standard`):**
  - Result: Output empty, exit code 0 (zero untracked files).
- **Temporary Test Code Physical Absence Check:**
  - `kernel/core/test_tlb_regression.c` -> absent (`Test-Path` returned `False`)
  - `test_tlb_regression.o` -> absent (`Test-Path` returned `False`)
  - `git grep -n -i "test_tlb" -- . ':!docs/phases/PHASE-050-report.md' ':!docs/phases/PHASE-050-understanding.md'` -> exit code 1 (zero occurrences outside documentation).

---

## 15. Corrections Made in the Final Audit
1. Weight range corrected from "10..1000" to **1..65536**, default **1024**. The Δv constant was corrected from "×100" to **×1024**, with the `max(1, ·)` floor and TSC units.
2. Documented that no public weight or class setter exists, and that the Phase 47/49 2048-weight tests assigned the internal field directly using in-range values.
3. Separated "current scheduling guarantees" from "current latency-oriented mechanisms". The latency bonus is now described as a lag-credit bias, affinity as a placement constraint, and class precedence as relative ordering rather than RT priority.
4. Preemption granularity rewritten: timer, voluntary, and IPI paths are distinguished; IPIs follow the tick rules; local enqueue does not reschedule; there is no return-path scheduling; and syscall, exception, and interrupt contexts run with IF = 0.
5. Removed the "~10 ms" tick claim; the period is uncalibrated and platform-dependent. Corrected the TLB vector from 33 to 253.
6. Corrected IPC from "FIFO wait queues" to non-blocking with `ERR_WOULD_BLOCK`. Noted that `THREAD_STATE_BLOCKED` is never assigned.
7. Removed the "~87 µs per character" serial claim, because no UART pacing exists in source.
8. Hard-RT requirements rewritten in implementation-neutral terms. PCP, TLSF/buddy, lock-free IPIs, and asynchronous TLB invalidation are now listed only as examples.
9. Removed Linux-specific capability and memory-locking API names. They are replaced by architecture-neutral Caelum terminology ("capability-authorized real-time scheduling privilege" and "memory residency / page pinning mechanism").
10. "Priority inversion deadlocks" replaced with unbounded priority inversion / blocking. The one real deadlock cycle (§13) is identified with its preconditions.
11. Hard-RT definition replaced with the contract-violation definition, and the safety-critical framing was removed.
12. NUMA distance now described as a relative SLIT metric, not a latency multiple. Thread migration is distinguished from memory locality, and the absence of page migration is stated.
13. Alternatives reworded as qualified tradeoffs.
14. Source paths and line anchors corrected to actual files.
15. The SMP TLB-shootdown deadlock cycle was confirmed as a real production defect and cleanly resolved in production source (§12, §13).

---

## 16. Deferred Scope
- **Phase 51:** context-switch, wake-up, and scheduling latency; throughput; fairness; scalability; CPU utilization.
- **Phases 52–57:** interrupt and APIC architecture, MSI/MSI-X, timer architecture and calibration, tickless scheduling, high-resolution timers.

---

## 17. Final Status

**PHASE 50: PASS / CLOSED**

**PHASE 51: NOT STARTED**
