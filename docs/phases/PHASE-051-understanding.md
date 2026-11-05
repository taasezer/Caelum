# Phase 51 Understanding: Scheduler Benchmarking

## 1. Exact Phase 51 Contract

From [`Phases.md`](file:///c:/Users/tahas/Caelum/Phases.md#L904-L915):

```text
# PHASE 51 — Scheduler Benchmarking

Measure:

- context-switch latency
- wake-up latency
- scheduling latency
- throughput
- fairness
- scalability
- CPU utilization
```

Phase 51 is an empirical measurement, characterization, and benchmarking phase.
It evaluates the existing Caelum scheduler architecture constructed across Phases 45–50.
Phase 51 is strictly bounded:
- It does **NOT** authorize implementing a new real-time scheduler, deadline scheduler, priority inheritance, or new scheduler classes.
- It does **NOT** start Phase 52 (Interrupt Architecture) or subsequent timer phases.
- Phase 50 explicitly established that Caelum does not provide hard real-time guarantees; Phase 51 benchmark results must not be conflated with formal real-time bounds.

---

## 2. Existing Scheduler Model (Source-Verified Baseline)

The actual production scheduler is implemented in [`kernel/core/scheduler.c`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c), [`kernel/core/thread.c`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c), and [`kernel/include/thread.h`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h):

### 2.1 Per-CPU Runqueues and Concurrency
- **Structure:** [`struct run_queue`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.h#L36-L49) embedded in [`struct cpu_local_data`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.h#L52-L92) at offset 64.
- **Locking:** Dedicated per-CPU ticket spinlocks `rq_locks[MAX_CPUS]` ([`scheduler.c:8`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L8)). Cross-CPU operations acquire locks in strictly ascending CPU ID order to eliminate AB-BA deadlocks.
- **Runqueue Queues:**
  1. `SCHED_CLASS_NORMAL`: sorted singly-linked list ordered by ascending `vruntime` (lowest `vruntime` at head).
  2. `SCHED_CLASS_BACKGROUND`: FIFO queue (`bg_head` and `bg_tail`).

### 2.2 Classes and Priority Hierarchy
- **`SCHED_CLASS_NORMAL` (0):** Proportional fair-share class based on virtual runtime (`vruntime`).
- **`SCHED_CLASS_BACKGROUND` (1):** Idle-priority scavenger class. Received cycles only when `normal_head == NULL` and no NORMAL thread is running. NORMAL strictly preempts BACKGROUND.

### 2.3 Weight System & Vruntime Accounting
- **Constants:**
  - `SCHED_WEIGHT_DEFAULT = 1024` ([`thread.h:19`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h#L19))
  - `SCHED_WEIGHT_MIN = 1` ([`thread.h:20`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h#L20))
  - `SCHED_WEIGHT_MAX = 65536` ([`thread.h:21`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h#L21))
- **Execution Delta:** Measured via hardware Time Stamp Counter (`rdtsc`):
  $$\Delta \text{runtime} = \text{TSC}_{\text{now}} - \text{thread}\to\text{exec\_start}$$
- **Virtual Runtime Delta:**
  $$\Delta \text{vruntime} = \max\left(1, \frac{\Delta \text{runtime} \times \text{SCHED\_WEIGHT\_DEFAULT}}{\text{clamped\_weight}}\right)$$
  Charged during both timer ticks (`timer_interrupt_handler`) and voluntary yields (`scheduler_yield(false)`).

### 2.4 Lag-Credit Floor & Epoch Normalization
- **New Thread Placement:** New threads inherit the global min vruntime across active CPUs:
  $$\text{new\_thread}\to\text{vruntime} = \text{scheduler\_get\_min\_vruntime}()$$
- **Latency Bonus (One-Tick Credit Floor):**
  $$\text{latency\_bonus} = \frac{2{,}000{,}000 \times \text{SCHED\_WEIGHT\_DEFAULT}}{w}$$
  $$\text{floor\_vruntime} = \max(0, \text{local\_min\_vruntime} - \text{latency\_bonus})$$
  $$\text{thread}\to\text{vruntime} = \max(\text{thread}\to\text{vruntime}, \text{floor\_vruntime})$$
- **Migration Normalization:** When migrating from CPU $S$ to CPU $D$, signed scheduling debt $\delta = T.\text{vruntime} - S.\text{local\_min\_vruntime}$ is preserved: $\text{reanchored} = D.\text{local\_min\_vruntime} + \delta$, subject to the one-tick latency bonus floor.

### 2.5 Preemption & Migration Mechanics
- **Periodic Ticks:** LAPIC timer interrupt (vector 32). Involuntary preemption occurs if `current->vruntime > normal_head->vruntime`.
- **Voluntary Yield:** `scheduler_yield(false)` immediately evaluates runnable candidates and switches if any runnable thread exists.
- **Reschedule IPIs:** `RESCHED_IPI_VECTOR = 34` triggers immediate preemption evaluation on remote CPUs.
- **CPU Affinity:** Strict constraint enforced via 64-bit mask `thread->cpu_affinity`. Threads never run on disallowed CPUs.
- **NUMA Placement & Work Stealing:** Initial placement (`find_target_cpu`) chooses the least-loaded CPU on `preferred_node`, spilling over to remote nodes ordered by ACPI SLIT distance only when `preferred_node` is fully saturated. Work stealing (`try_steal_work`) steals runnable NORMAL threads from overloaded donor CPUs, preferring same-node donors (distance 10) before remote-node donors (distance 20).

---

## 3. Benchmark Targets and Measurement Methodology

Phase 51 requires measuring seven distinct properties:

```mermaid
flowchart TD
    subgraph BenchmarkTargets["Phase 51 Required Metrics"]
        M1["1. Context-Switch Latency<br>(Cycles to save, switch stacks, and restore)"]
        M2["2. Wake-up Latency<br>(Time from enqueue/wake to first instruction)"]
        M3["3. Scheduling Latency<br>(Dispatch delay from preemption/runqueue arrival)"]
        M4["4. Throughput<br>(Context switches/sec & iterations/sec under load)"]
        M5["5. Fairness<br>(Equal & weighted 4:2:1 CPU runtime distribution)"]
        M6["6. Scalability<br>(1 vs 2 vs 4 CPU throughput & runqueue contention)"]
        M7["7. CPU Utilization<br>(Active compute vs idle/halt fraction)"]
    end
```

### 3.1 Metric 1: Context-Switch Latency
- **Definition:** The elapsed CPU time (measured in TSC cycles) required to execute `arch_context_switch` and `thread_switch`, saving caller-saved/callee-saved registers, updating CR3 if necessary, swapping `%rsp`, and restoring the incoming thread context.
- **Methodology:**
  - Create two cooperating kernel threads pinned to CPU 0 via `thread_set_affinity(t, 1ULL << 0)`.
  - The two threads ping-pong yield to each other across $N = 1000$ consecutive voluntary context switches (`scheduler_yield(false)`).
  - Measure total TSC elapsed over the run and per-switch latency:
    $$\text{Latency}_{\text{avg}} = \frac{\text{TSC}_{\text{end}} - \text{TSC}_{\text{start}}}{2 \times N}$$
  - Also record minimum and maximum per-switch cycles to quantify jitter.

### 3.2 Metric 2: Wake-up Latency
- **Definition:** The elapsed time from when an inactive/newly awakened thread is placed into the runqueue (`scheduler_enqueue`) until the thread begins executing its instructions on the target CPU.
- **Methodology:**
  - Thread A records $\text{TSC}_{\text{wake}}$ immediately before calling `scheduler_enqueue(target)`.
  - Target thread records $\text{TSC}_{\text{exec}}$ as the first instruction executed upon dispatch.
  - Latency is calculated as $\text{TSC}_{\text{exec}} - \text{TSC}_{\text{wake}}$.
  - Test across two scenarios:
    1. **Local wake-up:** Enqueued onto the current CPU where preemption occurs on next yield.
    2. **Remote SMP wake-up:** Enqueued onto an idle remote CPU, triggered via `RESCHED_IPI_VECTOR = 34`.

### 3.3 Metric 3: Scheduling Latency
- **Definition:** The delay between a thread becoming runnable and being selected by the scheduler when other competing threads are running.
- **Methodology:**
  - Enqueue a thread into a busy runqueue with $K$ competing threads.
  - Record the timestamp when the thread is enqueued versus when it is chosen by `scheduler_yield()` / `timer_interrupt_handler()`.
  - Repeat across varying runqueue depths ($K = 1, 2, 4, 8$) to measure the effect of $O(N)$ sorted linked-list traversal on dispatch delay.

### 3.4 Metric 4: Throughput
- **Definition:** Rate of productive work completed by the scheduler per unit time.
- **Methodology:**
  - Measure total context switches per million cycles across competing threads.
  - Measure execution event completion rate: $M$ threads executing standardized compute loops under timer tick preemption.

### 3.5 Metric 5: Fairness
- **Definition:** Accuracy with which the scheduler partitions CPU time according to assigned weights.
- **Methodology:**
  - **Equal-Weight Test:** Two NORMAL threads with $W_1 = 1024, W_2 = 1024$ executing concurrently on a single CPU for a fixed cycle budget. Expected ratio: $1.000 \pm 0.05$.
  - **Weighted Test:** Three NORMAL threads with $W_A = 2048, W_B = 1024, W_C = 512$ (expected ratio $4 : 2 : 1$). Measure actual `runtime_total` charged by the scheduler.
  - **Class Hierarchy Test:** One NORMAL thread and one BACKGROUND thread competing for CPU time. Verify that BACKGROUND receives 0 cycles while NORMAL is saturated, but runs when NORMAL yields/completes.

### 3.6 Metric 6: Scalability
- **Definition:** System throughput progression as CPU count scales from 1 to 4 cores, and lock contention on per-CPU runqueues.
- **Methodology:**
  - Measure independent thread execution throughput on 1 CPU, 2 CPUs, and 4 CPUs.
  - Measure work-stealing overhead and cross-CPU migration scalability under asymmetric loads (overloaded CPU 0 with idle CPUs 1–3).

### 3.7 Metric 7: CPU Utilization
- **Definition:** Fraction of total available CPU cycles spent executing workload threads versus idling.
- **Methodology:**
  - Run balanced workloads ($N_{\text{threads}} = N_{\text{cpus}}$) and under-loaded workloads ($N_{\text{threads}} < N_{\text{cpus}}$).
  - Measure time spent in idle thread / halt versus productive thread execution across all online CPUs.

---

## 4. Experimental Controls

| Parameter | Control Specification |
| :--- | :--- |
| **Hardware Platform** | QEMU x86_64 (`q35` machine model, OVMF UEFI firmware) |
| **CPU Topologies** | 1. Single-Core UMA: `-smp 1 -m 512M`<br>2. 4-Core SMP UMA: `-smp 4 -m 512M`<br>3. 2-Node NUMA: `-smp 4 -m 512M -numa node,nodeid=0,cpus=0-1 -numa node,nodeid=1,cpus=2-3 -numa dist,src=0,dst=1,val=20` |
| **Measurement Clock** | Hardware Time Stamp Counter (`rdtsc` / `read_tsc()`), 64-bit monotonic cycle count |
| **I/O Isolation** | **Crucial:** Serial logging (`kernel_print`, `print_hex`) is strictly prohibited during measurement loops. Printing polling COM1 port `0x3F8` severely distorts timing. All measurement data must be recorded into memory arrays during execution and printed only after the benchmark run completes. |
| **Warm-up & Iterations** | Warm-up phase of 10 cycles before recording; minimum 100 to 1,000 iterations for latency loops. Min, max, and mean reported. |
| **Interrupt State** | Explicitly track and document `IF` status during benchmark sections. |

---

## 5. Known Limitations & Non-Goals

1. **Virtualization Artifacts:** Timing measurements reflect QEMU emulated execution (TCG or KVM on host hardware). Absolute nanosecond conversions depend on host CPU frequency and QEMU timer virtualization. Results are reported in exact TSC cycles and ratios.
2. **Uncalibrated Timer:** As established in Phase 50, the periodic LAPIC timer tick is uncalibrated. Preemption interval is platform-dependent.
3. **No Hard Real-Time Proof:** Phase 50 concluded that Caelum does not support hard real-time. Benchmarked latencies (e.g. context switch ~300-800 cycles) represent observed empirical distributions, **not** guaranteed upper bounds or proven WCET.
4. **$O(N)$ Runqueue Scaling:** The current `run_queue` is a linked list. As $N$ threads increase, insertion latency scales linearly. Benchmarks will quantify this effect directly.

---

## 6. Temporary Infrastructure Plan

Per Caelum repository discipline, all benchmarking harness code must be strictly isolated and temporary:
1. **Source File:** `kernel/core/test_bench_sched.c` containing all 7 benchmark test scenarios.
2. **Build Integration:** Temporary compilation and link rule in `build.sh`.
3. **Kernel Entry Hook:** Invoked during boot stage from `kernel/arch/x86_64/smp.c` (or BSP initialization) when benchmark mode is enabled.
4. **Teardown:** Upon completion of empirical data collection, `test_bench_sched.c` and its object file will be physically deleted, kernel hooks removed, and `build.sh` restored to production-only configuration before clean build and production QEMU verification.
