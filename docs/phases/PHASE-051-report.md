# Caelum Phase 51 — Canonical Final Report (Audited & Corrected)
## Scheduler Benchmarking, Independent Audit, Targeted Methodology Correction & Final Adversarial Audit

**Phase:** 51
**Status:** **PASS WITH LIMITATIONS — phase scope met, documented metrics remain limited**
**Date:** 2026-10-22 (Independent Audit, Methodology Correction & Final Adversarial Audit: 2026-11-05)
**Target:** x86_64 (SMP, 4 vCPUs, NUMA, UEFI under QEMU)
**Authoritative Specification:** [`PHASES.md`](file:///c:/Users/tahas/Caelum/PHASES.md#L904-L915)
**Pre-Implementation Plan:** [`docs/phases/PHASE-051-understanding.md`](file:///c:/Users/tahas/Caelum/docs/phases/PHASE-051-understanding.md)
**Next Phase:** Phase 52 (Part IX — Interrupts and Timers: **NOT STARTED**)

---

### 1. Executive Summary & Audit Outcome

Phase 51 executes the empirical benchmarking and performance characterization of the Caelum kernel scheduler as specified in [`PHASES.md`](file:///c:/Users/tahas/Caelum/PHASES.md#L904-L915):
```markdown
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

Phase 51 proceeded through four documented stages:
1. **Initial Benchmark Execution (Historical Runs 1 & 2):** Executed all seven benchmark domains in QEMU (`-M q35 -smp 4 -m 512M`).
2. **Independent Final Benchmark Audit:** Audited the historical harness (`kernel/core/test_bench_sched.c`) and serial logs against the production scheduler implementation. Confirmed that **Context-Switch Latency (Metric 1)**, **Wake-Up Latency (Metric 2)**, **Throughput (Metric 4)**, **Class Precedence (Metric 5C)**, and **4-CPU Parallel Scalability (Metric 6)** were empirically substantiated (with documented virtualization/sampling limitations), but reclassified three areas as **INCONCLUSIVE** due to harness-level methodological flaws: **Scheduling Latency (Metric 3)**, **Equal-Weight & Weighted Proportional Fairness (Metrics 5A & 5B)**, and **Actual CPU Utilization (Metric 7)**.
3. **Targeted Benchmark Methodology Correction:** Without modifying any production scheduler policy or kernel code, redesigned and re-executed isolated, statistically rigorous experiments for the three inconclusive benchmark areas (**Metrics 3, 5A/5B, and 7**) plus a **Cross-CPU TSC Offset Calibration Probe**, followed by full temporary-infrastructure teardown and clean production verification.
4. **Final Independent Adversarial Audit & Closure:** Independently audited all seven benchmark metrics (both historical Metrics 1, 2, 4, 5C, 6 and redesigned Metrics 3, 5A/5B, 7) from retained transcript source and serial logs, recomputed every reported ratio, percentage, speedup, and summary statistic, performed a line-by-line adversarial audit of production scheduler and thread lifecycle code, verified physical removal of all temporary benchmark files/hooks, and executed a fresh clean production build plus 4-vCPU UMA and 2-node NUMA production QEMU boots.

#### Overall Final Verdict
**PASS WITH LIMITATIONS — phase scope met, documented metrics remain limited**

- **Production Kernel Integrity:** Zero lines of production scheduler or kernel source code were modified during Phase 51, the targeted methodology correction pass, or the final adversarial audit. All Phase 50 TLB shootdown fixes remain intact. Clean production builds and 4-vCPU UMA / 2-node NUMA QEMU boots succeed with 0 errors and 0 warnings.
- **Resolution of Previously Inconclusive Metrics:** All three targeted areas (**Scheduling Latency**, **Equal & Weighted Fairness**, and **Actual Wall-Clock CPU Utilization**) have been corrected and substantiated with multi-sample / multi-repetition distributions (`Mean`, `Median`, `Min`, `Max`, `StdDev`) and explicit lifecycle/reaping verification. Documented platform limitations (QEMU non-invariant virtual TSC and host OS vCPU scheduling stalls, partial raw-sample serial emission for $N=32$ scheduling latency and historical $N=395$ switch samples, idle-CPU denominator assignment when `current_thread == NULL`, and single-sample bounds on untouched historical Metrics 4 and 6) remain transparently noted.

| Metric # | Benchmark Area | Sub-Metric | Historical Audit Verdict (Runs 1 & 2) | Final Adversarial Audit Verdict | Summary of Evidence & Limitations |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **1** | **Context-Switch Latency** | Intra-CPU ping-pong (`CPU 1`) | **PASS WITH LIMITATIONS** | **PASS WITH LIMITATIONS** | Historical Run 2: up to 395 post-warmup same-CPU (`CPU 1`) samples (`5,136` min, `6,646` mean, `198,596` max cycles; Run 1: `5,240` min, `11,352` mean, `292,450` max); filters outliers $\ge 500,000$ cycles. Raw sample array not printed over serial (`Median`/`StdDev` unavailable offline). |
| **2** | **Wake-Up Latency** | Local (`CPU 0 -> 0`) | **PASS WITH LIMITATIONS** | **PASS WITH LIMITATIONS** | Historical Run 2: 8 post-warmup same-CPU samples (`7,835` min, `8,436` mean, `9,031` max cycles; Run 1: `7,584` min, `8,080` mean, `8,760` max). Small sample size ($N=8$), raw samples not emitted over serial. |
| | | Remote IPI (`CPU 0 -> 1`) | **PASS WITH LIMITATIONS** | **PASS WITH LIMITATIONS** | Historical Run 2: 8 post-warmup cross-CPU samples (`73,272` min, `184,589` mean, `250,485` max cycles; Run 1: `55,293` min, `120,462` mean, `294,909` max). Cross-CPU TSC offset calibrated at $-67$ to $+62$ cycles (`Min RTT` $505\text{--}903$ cycles, $< 0.12\%$ of signal). |
| **3** | **Scheduling Latency** | Queue Depths $K \in \{1, 2, 4, 8\}$ | *INCONCLUSIVE (Historical)* | **PASS WITH LIMITATIONS** *(Corrected)* | Isolated on CPU 1 (same-CPU TSC, 5 warm-up + $N=32$ samples/depth, 2,000-op LCG workload, full `tid == 0` reaping verified). Mode 3-I median turnaround scales monotonically: `31,637` ($K=1$) $\to$ `57,666` ($K=2$) $\to$ `114,272` ($K=4$) $\to$ `227,310` ($K=8$) cycles; median dispatch latency scales from `5,353` ($K=1$) to `6,073` ($K=8$) cycles. Parametric `Mean`/`StdDev` at $K=4,8$ reflect single-sample QEMU host vCPU stalls; first 8 raw samples `[0..7]` of 32 printed to serial. |
| **4** | **Throughput** | Switches per $10^6$ cycles | **PASS WITH LIMITATIONS** | **PASS WITH LIMITATIONS** | Historical Run 2: `100` switches on CPU 1 over `1,458,918` CPU 0 cycles (`68` switches/Mcycles; Run 1: `104` in `1,134,622` cycles = `91` switches/Mcycles). CPU 0 wall window includes enqueue/teardown barrier; single run ($N=1$) per boot. |
| **5** | **Fairness** | 5A: Equal Weight (`1024:1024`) | *INCONCLUSIVE (Historical: `0.740`)* | **PASS — independently substantiated** *(Corrected)* | 3 runs $\times 80\text{M}$ cycles on CPU 1 under pure LAPIC timer preemption (no voluntary yields, final slice flushed): Ratios **`1.002`**, **`1.000`**, **`0.993`** (Mean `0.998`, Median `1.000`, StdDev `0.003`; max error `0.698%`). Across 12 runs (`4 boots × 3 reps`), all ratios in `[0.986, 1.009]`. |
| | | 5B: Weighted (`2048:1024:512`) | *INCONCLUSIVE (Historical: `1.559:0.909:1`)* | **PASS WITH LIMITATIONS** *(Corrected)* | 3 runs $\times 100\text{M}$ cycles on CPU 1 under pure LAPIC timer preemption: Shares Mean **`56.845% : 28.696% : 14.456%`** vs. ideal **`57.143% : 28.571% : 14.286%`** ($\le 0.30\%$ mean share error; normalized ratios `3.897:1.984:1`, `3.887:1.965:1`, `4.013:2.004:1`; discrete timer-tick boundary quantum $\approx 0.55\%$). |
| | | 5C: Class Precedence (`NORMAL` vs `BG`) | **PASS — independently substantiated** | **PASS — independently substantiated** | `0` `BACKGROUND` cycles/iterations while `NORMAL` thread runnable across both historical runs and Benchmark 7A observer isolation (`0` cycles over $3 \times 50\text{M}$ cycles). |
| **6** | **Scalability** | Fixed total work (4 tasks $\times 10^5$ iters) | **PASS WITH LIMITATIONS** *(2-CPU Run 2 datapoint INCONCLUSIVE)* | **PASS WITH LIMITATIONS** | Historical Run 2: 4-CPU speedup `1.971x` (`5,091,462` $\to$ `2,582,691` cycles). 2-CPU achieved `1.881x` in Run 1 (`4,960,869` $\to$ `2,636,046`) vs `0.719x` single-sample QEMU straggler spike in Run 2 (`7,080,735`). 4-CPU mask (`0xF`) shares CPU 0 with polling master; $N=1$ per config per boot. |
| **7** | **CPU Utilization** | Actual Wall-Clock Runtime / Available Time | *INCONCLUSIVE (Historical `28.916%` mislabelled)* | **PASS WITH LIMITATIONS** *(Corrected)* | Interrupt-atomic same-CPU $\Delta \text{runtime\_total} / \Delta T_{\text{wall}}$ across 3 runs $\times 50\text{M}$ cycles: **7A (4/4 CPUs Saturated, 0 Observer Cycles):** Mean **`99.993%`** (Median `99.994%`); **7B (2/4 CPUs Active, 2 Idle):** Mean **`49.994%`** (Ideal `50.000%`); **7C (Graded Duty 100%/50%/0%/0%):** Mean **`37.518%`** (Ideal `37.500%`). Idle CPUs (`current_thread == NULL`) use active-worker wall window as denominator. |

---

### 2. Source & Evidence Provenance Verification

Because repository discipline mandates deleting temporary test infrastructure prior to phase closure, the report distinguishes three tiers of evidence:

1. **Directly Verifiable in Current Git Working Tree (`c:\Users\tahas\Caelum`):**
   - Authoritative contract: [`PHASES.md`](file:///c:/Users/tahas/Caelum/PHASES.md#L904-L915), [`REQUIREMENTS.md`](file:///c:/Users/tahas/Caelum/REQUIREMENTS.md), [`NON_GOALS.md`](file:///c:/Users/tahas/Caelum/NON_GOALS.md).
   - Production scheduler & accounting code: [`kernel/core/scheduler.c`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c), [`kernel/core/thread.c`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c), [`kernel/include/thread.h`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h), [`kernel/arch/x86_64/switch.S`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/switch.S), [`kernel/arch/x86_64/smp.c`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.c), [`kernel/arch/x86_64/smp.h`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.h).
   - Post-cleanup production boot log: [`qemu_output.txt`](file:///c:/Users/tahas/Caelum/qemu_output.txt) (confirming clean 4-vCPU production boot through `CAELUM BOOT STAGE SUCCESS`).
2. **Verifiable from Retained Session Transcript Logs (`transcript.jsonl` / `transcript_full.jsonl`):**
   - Historical 619-line C source of the initial temporary harness `kernel/core/test_bench_sched.c` (`transcript_full.jsonl` line 17236, `step_index: 17222`) and historical serial outputs for **Historical Run 1** (line 17229, `step_index: 17215`) and **Historical Run 2** (line 17268, `step_index: 17254`, and line 17282, `step_index: 17268`).
   - Redesigned temporary harness source `kernel/core/test_bench_sched.c` (`transcript_full.jsonl` line 17466, `step_index: 17452`, plus incremental refinements at lines 17519, 17521, and 17537) and complete serial outputs of the **Targeted Methodology Correction Suite** (`task-17492` at line 17508, `task-17502` at line 17518, `task-17510` in `tasks/task-17510.log`, and final dual-mode run `task-17526` at `transcript_full.jsonl` line 17544, `step_index: 17530`).
3. **Not Independently Verifiable Offline (In-RAM Only Sample Arrays):**
   - In Historical Runs 1 & 2, individual sample elements of `b1_samples[0..399]`, `local_samples[0..9]`, `remote_samples[0..9]`, and weighted fairness loop counters `b5_iters_a/b/c` were held only in guest RAM and were not emitted over serial.
   - In the redesigned Metric 3 suite (`task-17526`), `bench_compute_stats()` computed `Mean`, `Median`, `Min`, `Max`, and `StdDev` in-kernel across all $N=32$ post-warmup samples per depth, while printing the first 8 raw samples (`Raw Samples [0..7]`) over serial as a compact preview. For Metrics 5A, 5B, and 7 (7A/7B/7C), all $R=3$ individual run counters and timestamps were emitted in full to serial output, allowing 100% offline recomputation of every summary statistic.

---

### 3. Production Scheduler Architecture & Accounting Baseline (Source-Verified)

Inspection of [`kernel/core/scheduler.c`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c), [`kernel/core/thread.c`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c), and [`kernel/arch/x86_64/switch.S`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/switch.S) establishes the exact production mechanisms:

1. **Per-CPU Runqueues & Locking:**
   - Each CPU owns `cld->rq` ([`smp.h:36-49`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.h#L36-L49)) protected by `rq_locks[cpu_id]` ([`scheduler.c:8`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L8)).
   - `SCHED_CLASS_NORMAL` (`0`) uses a singly-linked list (`normal_head`) sorted by ascending `vruntime` ([`rq_enqueue_normal`, `scheduler.c:24-53`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L24-L53)).
   - `SCHED_CLASS_BACKGROUND` (`1`) uses a FIFO queue (`bg_head`/`bg_tail`, [`rq_enqueue_background`, `scheduler.c:55-65`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L55-L65)) serviced only when `normal_head == NULL`.
2. **Exact Runtime & Virtual Runtime Accounting (`rq_update_clock_locked`, [`scheduler.c:99-148`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L99-L148)):**
   - When a thread `next` is selected to run in `scheduler_yield` ([`scheduler.c:1064`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L1064)), the scheduler records:
     $$\text{next}\to\text{exec\_start} = \text{read\_tsc}()$$
     *before* releasing `rq_locks[cpu_id]` and invoking `thread_switch(current, next)`.
   - On the next `scheduler_yield(is_tick)` call on that CPU ([`scheduler.c:873, 895`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L873)), `now = read_tsc()` is taken after acquiring `rq_locks[cpu_id]`, and `rq_update_clock_locked` computes:
     $$\Delta \text{runtime} = \begin{cases} \text{now} - \text{curr}\to\text{exec\_start} & \text{if } \text{curr}\to\text{exec\_start} \ne 0 \text{ and } \text{now} > \text{curr}\to\text{exec\_start} \\ 1000 & \text{otherwise} \end{cases}$$
     $$\text{curr}\to\text{runtime\_total} \mathrel{+}= \Delta \text{runtime}, \quad \text{curr}\to\text{exec\_start} = \text{now}$$
     $$\Delta \text{vruntime} = \max\left(1, \left\lfloor \frac{\Delta \text{runtime} \times 1024}{w} \right\rfloor\right), \quad \text{curr}\to\text{vruntime} \mathrel{+}= \Delta \text{vruntime}$$
   - **Important Lifecycle Accounting Detail ([`thread_return_handler`, `thread.c:192-203`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c#L192-L203)):** When a thread returns from its entry function, `thread_return_handler()` calls `thread_exit(current)` (which sets `current->state = THREAD_STATE_DEAD`) *before* calling `scheduler_yield(false)`. Because `rq_update_clock_locked()` only updates `curr->runtime_total` when `curr->state == THREAD_STATE_RUNNING` ([`scheduler.c:105`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L105)), a benchmark worker that exits without first calling `scheduler_yield(true)` / `scheduler_yield(false)` while `THREAD_STATE_RUNNING` will drop its final partial execution slice. All redesigned benchmarks in Section 6 explicitly flush the final slice via `scheduler_yield(true)` while `state == THREAD_STATE_RUNNING` before snapshotting `runtime_total` and exiting.
3. **Exact Context-Switch & Reaping Path ([`thread.c:18-29, 207-264`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c#L18-L29), [`switch.S:8-100`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/switch.S#L8-L100)):**
   - `thread_switch(prev, next)` updates `cld->current_thread = next`, `cld->prev_thread = prev`, increments `next->context_switches`, updates `cld->tss.rsp0 = next->kernel_stack_base + 8192`, saves/restores 512-byte x87/SSE state via `fxsave` and `fxrstor`, and calls `arch_context_switch(&prev->rsp, next->rsp, cr3)`.
   - `arch_context_switch` saves `rflags` (`pushfq`) and the 6 System V AMD64 callee-saved registers (`%rbp, %rbx, %r12–%r15`), swaps `%rsp`, conditionally updates `%cr3`, restores `%r15–%r12, %rbx, %rbp` and `rflags` (`IF=0`), and returns.
   - Upon return (or in `thread_start_stub` / `thread_reap_and_halt`), `thread_deferred_enqueue()` clears `cld->prev_thread` and either re-enqueues `previous` (if `THREAD_STATE_RUNNABLE`) or calls `kobject_release(&previous->kobj)` (if `THREAD_STATE_DEAD`), which invokes `thread_destroy_callback()` and sets `previous->tid = 0` under `thread_table_lock`.

---

### 4. Preserved Historical Measurements (Initial Runs 1 & 2)

All measurements from Historical Runs 1 and 2 are preserved verbatim below together with their independent audit verdicts:

| Benchmark Metric | Parameter | Historical Run 1 (Pre-Barrier) | Historical Run 2 (Initial Reported) | Unit | Historical Audit Verdict |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **1. Context-Switch Latency** | Switches Completed | 400 | **400** | switches | **PASS WITH LIMITATIONS** |
| | Total Elapsed TSC (CPU 0) | 8,629,732 | **5,856,436** | TSC cycles | |
| | Mean Switch Latency (CPU 1) | 11,352 | **6,646** | TSC cycles | |
| | Min Switch Latency (CPU 1) | 5,240 | **5,136** | TSC cycles | |
| | Max Switch Latency (CPU 1) | 292,450 | **198,596** | TSC cycles | |
| **2. Wake-Up Latency** | Local Mean (`CPU 0 -> 0`) | 8,080 | **8,436** | TSC cycles | **PASS WITH LIMITATIONS** |
| | Local Min / Max | 7,584 / 8,760 | **7,835 / 9,031** | TSC cycles | |
| | Remote IPI Mean (`CPU 0 -> 1`) | 120,462 | **184,589** | TSC cycles | **PASS WITH LIMITATIONS** |
| | Remote IPI Min / Max | 55,293 / 294,909 | **73,272 / 250,485** | TSC cycles | |
| **3. Scheduling Latency** *(Historical)* | Queue Depth 1 Delay | 274,750 | **601,527** | TSC cycles | **INCONCLUSIVE** *(See Sec. 6.2)* |
| | Queue Depth 2 Delay | 173,803 | **1,137,510** | TSC cycles | **INCONCLUSIVE** *(See Sec. 6.2)* |
| | Queue Depth 4 Delay | 151,455 | **34,860** | TSC cycles | **INCONCLUSIVE** *(See Sec. 6.2)* |
| **4. Scheduler Throughput** | Total Switches / Elapsed Cycles | 104 / 1,134,622 | **100 / 1,458,918** | switches / cycles | **PASS WITH LIMITATIONS** |
| | Throughput Rate | 91 | **68** | switches / $10^6$ cycles | |
| **5. Fairness & Precedence** *(Historical)* | 5A: Equal (`1024:1024`) Thread A | 505,953 (iters=0*) | **518,171 (iters=3)** | TSC cycles | **INCONCLUSIVE** *(See Sec. 6.3)* |
| | 5A: Equal (`1024:1024`) Thread B | 105,135,505* (iters=0*) | **699,840 (iters=2)** | TSC cycles | **INCONCLUSIVE** *(See Sec. 6.3)* |
| | 5A: Observed Ratio A/B | 0.927* | **0.740** | ratio (ideal 1.000) | **INCONCLUSIVE** *(See Sec. 6.3)* |
| | 5B: Weighted (`2048`) Thread A | 190,037 | **399,735** | TSC cycles | **INCONCLUSIVE** *(See Sec. 6.3)* |
| | 5B: Weighted (`1024`) Thread B | 319,896 | **233,004** | TSC cycles | **INCONCLUSIVE** *(See Sec. 6.3)* |
| | 5B: Weighted (`512`) Thread C | 53,267 | **256,254** | TSC cycles | **INCONCLUSIVE** *(See Sec. 6.3)* |
| | 5B: Observed Ratios `A/C : B/C : C/C` | `3.567 : 6.005 : 1.000` | **`1.559 : 0.909 : 1.000`** | ratio (expected `4:2:1`) | **INCONCLUSIVE** *(See Sec. 6.3)* |
| | 5C: `BACKGROUND` runs while `NORMAL` runnable | 0 | **0** | iterations | **PASS — independently substantiated** |
| **6. Multi-Core Scalability** | 1 Core (`CPU 1`) | 4,960,869 | **5,091,462** | TSC cycles | **PASS WITH LIMITATIONS** |
| | 2 Cores (`CPUs 1 & 2`) | 2,636,046 (`1.881x`) | **7,080,735 (`0.719x`)** | TSC cycles | **INCONCLUSIVE** (Run 2 2-CPU jitter) |
| | 4 Cores (`CPUs 0–3`) | 3,790,881 (`1.308x`) | **2,582,691 (`1.971x`)** | TSC cycles | **PASS WITH LIMITATIONS** |
| **7. CPU Utilization** *(Historical)* | Per-CPU Iterations (`CPU 0:1:2:3`) | `82 : 91 : 90 : 94` | **`80 : 88 : 91 : 88`** | loop iterations | **PASS WITH LIMITATIONS** (distribution) |
| | Reported "Utilization Ratio" | `29.750%` | **`28.916%`** | $\frac{\sum \text{iters} \times 100}{300 \times 4}$ | **INCONCLUSIVE** *(See Sec. 6.4)* |

*\*Note on Historical Run 1 Benchmark 5A: In Run 1, `ta->runtime_total` and `tb->runtime_total` were read inside separate `kernel_print` calls without a completion barrier; while CPU 0 spent ~104.6M cycles printing `Thread A runtime_total` over UART `0x3F8`, Thread B continued executing on CPU 1.*

---

### 5. Complete Independent Adversarial Audit of Historical Runs 1 & 2 (Metrics 1, 2, 3, 4, 5, 6, 7)

1. **Metric 1 — Context-Switch Latency (`PASS WITH LIMITATIONS`):**
   - **Exact Measurement Boundary (`transcript_full.jsonl` line 17236):** Two `SCHED_CLASS_NORMAL` worker threads (`t1`, `t2`) pinned to **CPU 1** (`affinity_mask = 1ULL << 1`), executing `B1_SWITCH_TARGET = 400` synchronous voluntary context switches via `scheduler_yield(false)`.
   - **Start/End Events & TSC Domain:** Same-CPU TSC (`CPU 1 -> CPU 1`). Each outgoing thread records `b1_last_tsc = bench_rdtsc()` on CPU 1 immediately before calling `scheduler_yield(false)`; the incoming thread records `now = bench_rdtsc()` on CPU 1 immediately upon returning from `scheduler_yield(false)`, storing `b1_samples[idx - 1] = now - prev`. Note: `Total Elapsed TSC` (`8,629,732` in Run 1, `5,856,436` in Run 2) was measured separately on **CPU 0** (`benchmark_master_thread`) across thread enqueue and completion polling, whereas `Mean`, `Min`, and `Max` (`11,352 / 5,240 / 292,450` in Run 1; `6,646 / 5,136 / 198,596` in Run 2) are genuine same-CPU (`CPU 1`) per-switch deltas.
   - **Code Path Included:** `spinlock_acquire_irqsave(&rq_locks[1])`, `rq_update_clock_locked()`, `rq_dequeue_normal()`, `spinlock_release(&rq_locks[1])` with `IF=0`, `thread_switch()` (512-byte `fxsave`/`fxrstor`, `tss.rsp0` update), `arch_context_switch()` (`pushfq`/`popfq`, 6 callee-saved GPRs, `%rsp` switch, conditional `%cr3` check), and `thread_deferred_enqueue()` (`scheduler_enqueue(previous)`).
   - **Warm-Up, Filtering & Limitations:** First 5 samples (`i = 0..4`) excluded as warm-up; remaining switches (`i = 5..399`, up to 395 samples) averaged with outlier filter `0 < s < 500000`. Raw elements of `b1_samples[]` were not printed to serial, so `Median`, `StdDev`, and exact count passing `< 500000` cannot be recomputed offline.

2. **Metric 2 — Wake-Up Latency (`PASS WITH LIMITATIONS`):**
   - **Exact Measurement Boundary (`transcript_full.jsonl` line 17236):** 10 iterations per sub-metric; first 2 iterations (`i = 0..1`) excluded as warm-up (`N = 8` measured samples averaged with filter `0 < s < 1000000`).
   - **2A Local Wake-Up (`CPU 0 -> CPU 0`):** Same-CPU TSC. `benchmark_master_thread` on CPU 0 creates `b2_target_worker` (`affinity = 1ULL << 0`), records `t_w = bench_rdtsc()` on CPU 0 immediately before `scheduler_enqueue(t)` + `scheduler_yield(false)`, and `b2_target_worker` records `t_e = bench_rdtsc()` at entry on CPU 0 (`delta = t_e - t_w`). Historical Run 1: Mean `8,080`, Min `7,584`, Max `8,760` cycles; Historical Run 2: Mean `8,436`, Min `7,835`, Max `9,031` cycles.
   - **2B Remote IPI Wake-Up (`CPU 0 -> CPU 1`):** Cross-CPU TSC. `benchmark_master_thread` on CPU 0 creates `b2_target_worker` (`affinity = 1ULL << 1`) while CPU 1 is idle, records `t_w = bench_rdtsc()` on CPU 0 immediately before `scheduler_enqueue(t)` (which sends `RESCHED_IPI_VECTOR = 34` via `lapic_send_ipi(1, 34)` at [`scheduler.c:510`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L510)), and `b2_target_worker` records `t_e = bench_rdtsc()` on CPU 1 upon dispatch from `resched_ipi_handler()`. Historical Run 1: Mean `120,462`, Min `55,293`, Max `294,909` cycles; Historical Run 2: Mean `184,589`, Min `73,272`, Max `250,485` cycles.
   - **Cross-CPU TSC Validity & Limitations:** The Cross-CPU TSC Calibration Probe (Section 6.1) confirms that CPU 0 $\leftrightarrow$ CPU 1 TSC offset under QEMU `-M q35 -smp 4` is within `[-50, +46]` cycles (`Min RTT = 515–898` cycles), which is `< 0.1%` of the `55,293–294,909`-cycle remote IPI wake-up signal. Documented limitations: small post-warmup sample size ($N=8$) and raw sample array not emitted to serial (`Median`/`StdDev` unavailable offline).

3. **Metric 3 — Historical Scheduling Latency (`INCONCLUSIVE`, Replaced in Section 6.2):**
   - Measured `t_disp (CPU 1) - t_enq (CPU 0)` with $N=1$ sample per depth ($k \in \{1, 2, 4\}$). Invalidated by: (a) competitors executing zero-work `while (!b3_stop_comp) scheduler_yield(false);` loops that hammered `rq_locks[1]`; (b) missing completion barrier between depths (`10` fast no-op yields on CPU 0 before resetting `b3_stop_comp = 0`, leaking live competitors across depths); and (c) newly created `target` receiving `vruntime = rq->local_min_vruntime` and inserting at the head of `rq->normal_head`.

4. **Metric 4 — Scheduler Throughput (`PASS WITH LIMITATIONS`):**
   - **Exact Measurement Boundary (`transcript_full.jsonl` line 17236):** Two `SCHED_CLASS_NORMAL` worker threads (`t1`, `t2`) pinned to **CPU 1** (`1ULL << 1`), each incrementing `b4_switches` and calling `scheduler_yield(false)` in a loop until `b4_stop == 1`. On **CPU 0**, `benchmark_master_thread` records `t_start = bench_rdtsc()`, enqueues `t1` and `t2`, executes 500 `scheduler_yield(false)` calls on CPU 0, sets `b4_stop = 1`, waits until `b4_done_count == 2`, and records `t_end = bench_rdtsc()`.
   - **Recomputed Arithmetic:**
     - Historical Run 1: $\lfloor \frac{104 \times 1,000,000}{1,134,622} \rfloor = 91$ switches / $10^6$ cycles (`10,909` cycles/switch).
     - Historical Run 2: $\lfloor \frac{100 \times 1,000,000}{1,458,918} \rfloor = 68$ switches / $10^6$ cycles (`14,589` cycles/switch).
   - **Limitations:** (a) Wall duration `t_end - t_start` (measured on CPU 0) includes initial `scheduler_enqueue(t1/t2)`, remote IPI wake-up of CPU 1, and teardown barrier wait (`b4_done_count == 2`), making it a conservative lower bound on steady-state switch rate; (b) single-run ($N=1$) measurement per boot without multi-run `Median`/`StdDev`.

5. **Metrics 5A & 5B — Historical Fairness (`INCONCLUSIVE`, Replaced in Section 6.3):**
   - Paced by 200–300 no-op `scheduler_yield(false)` calls on an empty CPU 0 runqueue (~40k–80k cycles), terminating CPU 1 workers after only 3 vs 2 iterations (`518,171 / 699,840 = 0.740` in 5A) and ~1–2 slices (`399,735 : 233,004 : 256,254` = `1.559 : 0.909 : 1.000` in 5B), while workers called voluntary `scheduler_yield(false)` every 200 `pause`s (which sets `preempt = true` unconditionally and bypasses multi-tick weight residency).

6. **Metric 5C — Class Precedence (`PASS — independently substantiated`):**
   - Verified `0` `SCHED_CLASS_BACKGROUND` iterations while `SCHED_CLASS_NORMAL` was runnable on CPU 1 across both historical runs, and independently corroborated in redesigned Benchmark 7A (`0` `BACKGROUND` observer cycles on CPU 0 across $3 \times 50,000,000$ cycles while `NORMAL` Worker 0 was runnable).

7. **Metric 6 — Multi-Core Scalability (`PASS WITH LIMITATIONS`):**
   - **Exact Measurement Boundary (`transcript_full.jsonl` line 17236):** Fixed total work across 4 `SCHED_CLASS_NORMAL` worker threads (`t[0..3]`), each executing `for (int i = 0; i < 100000; i++) acc += i;` (`volatile uint64_t acc`, `400,000` total volatile additions). Preceded by 1 warm-up execution `measure_parallel_workload(1ULL << 1)`. Tested across 1-CPU (`affinity_mask = 1ULL << 1`), 2-CPU (`(1ULL << 1) | (1ULL << 2)`), and 4-CPU (`0xFULL`).
   - **Recomputed Arithmetic ($S_{1 \to k} = \lfloor \frac{T_1 \times 1000}{T_k} \rfloor / 1000$):**
     - Historical Run 1: $T_1 = 4,960,869$ cycles (`1.000x`), $T_2 = 2,636,046$ cycles ($\lfloor \frac{4,960,869,000}{2,636,046} \rfloor = 1,881 \to 1.881\text{x}$), $T_4 = 3,790,881$ cycles ($\lfloor \frac{4,960,869,000}{3,790,881} \rfloor = 1,308 \to 1.308\text{x}$).
     - Historical Run 2: $T_1 = 5,091,462$ cycles (`1.000x`), $T_2 = 7,080,735$ cycles ($\lfloor \frac{5,091,462,000}{7,080,735} \rfloor = 719 \to 0.719\text{x}$, host vCPU straggler stall), $T_4 = 2,582,691$ cycles ($\lfloor \frac{5,091,462,000}{2,582,691} \rfloor = 1,971 \to 1.971\text{x}$).
   - **Limitations:** (a) In the 4-CPU test (`0xFULL`), `scheduler_enqueue` assigns one worker to CPU 0 where it shares the runqueue with `benchmark_master_thread` (which polls `b6_done_count` via `scheduler_yield(false)`), whereas the 1-CPU and 2-CPU tests run exclusively on APs (CPUs 1–2); (b) `t_end - t_start` (measured on CPU 0) includes `scheduler_enqueue` and remote IPI wake-up overhead; (c) single sample ($N=1$) per configuration per boot, with Run 2's 2-CPU datapoint classified as `INCONCLUSIVE` due to QEMU host vCPU preemption.

8. **Metric 7 — Historical CPU Utilization (`INCONCLUSIVE`, Replaced in Section 6.4):**
   - The historical `28.916%` value was computed as $\frac{(80+88+91+88) \times 100}{300 \times 4} = 28.916\%$, dividing worker iterations (500 `pause`s + yield) by $4 \times 300$ master yields (0 `pause`s) and ignoring `t_start`/`t_end`.

---

### 6. Targeted Benchmark Methodology Correction (Newly Executed Measurements)

To resolve the three `INCONCLUSIVE` benchmark areas identified in the independent audit without modifying any production scheduler code, a redesigned temporary benchmark suite (`kernel/core/test_bench_sched.c`) was implemented, executed in QEMU (`-M q35 -smp 4 -m 512M`), adversarially audited, and subsequently torn down.

#### 6.1 Cross-CPU TSC Integrity & Offset Calibration Probe

- **Methodology:**
  - Inspected `CPUID.80000007H:EDX[8]` (Invariant TSC bit).
  - Executed a 32-round (4 warm-up + 28 measured) atomic cache-line ping-pong rendezvous between CPU 0 and each remote CPU $c \in \{1, 2, 3\}$. In each round $r$, CPU 0 reads $T_0 = \text{rdtsc}()$, signals CPU $c$, CPU $c$ reads $T_c = \text{rdtsc}()$ and signals CPU 0, and CPU 0 reads $T_1 = \text{rdtsc}()$.
  - Minimum round-trip time $\text{RTT}_{\min} = \min_r (T_1 - T_0)$ bounds the one-way synchronization uncertainty to $\pm \frac{\text{RTT}_{\min}}{2}$, with estimated cross-CPU TSC offset at minimum RTT:
    $$\widehat{\Delta}_{\text{TSC}}(0 \to c) = T_c - \left(T_0 + \left\lfloor \frac{T_1 - T_0}{2} \right\rfloor\right)$$
- **Empirical Results across 4 Independent Boot Runs:**
  - `CPUID.80000007H:EDX[8]` (Invariant TSC): `0` (not advertised by default QEMU virtual CPU model).
  - **Run A (`task-17492`):** CPU 1: $\text{RTT}_{\min} = 515$, Offset $= +46$ cyc; CPU 2: $\text{RTT}_{\min} = 615$, Offset $= -67$ cyc; CPU 3: $\text{RTT}_{\min} = 734$, Offset $= +32$ cyc.
  - **Run B (`task-17502`):** CPU 1: $\text{RTT}_{\min} = 647$, Offset $= -50$ cyc; CPU 2: $\text{RTT}_{\min} = 526$, Offset $= +62$ cyc; CPU 3: $\text{RTT}_{\min} = 618$, Offset $= -35$ cyc.
  - **Run C (`task-17510`):** CPU 1: $\text{RTT}_{\min} = 531$, Offset $= +31$ cyc; CPU 2: $\text{RTT}_{\min} = 505$, Offset $= +4$ cyc; CPU 3: $\text{RTT}_{\min} = 531$, Offset $= +29$ cyc.
  - **Run D (`task-17526`):** CPU 1: $\text{RTT}_{\min} = 898$, Offset $= -38$ cyc; CPU 2: $\text{RTT}_{\min} = 903$, Offset $= -42$ cyc; CPU 3: $\text{RTT}_{\min} = 886$, Offset $= +26$ cyc.
- **Interpretation:** Under QEMU `-M q35 -smp 4`, all 4 vCPUs share the host TSC timebase with observed cross-CPU offset within $\pm 67$ cycles (well within half the minimum cache-line round-trip time of `~250–450` cycles). Nevertheless, **all redesigned measurements for Metrics 3, 5A/5B, and 7 keep both start and end timestamps on the exact same CPU**, eliminating cross-CPU TSC skew completely.

---

#### 6.2 Corrected Metric 3: Isolated Same-CPU Scheduling Latency (`K = 1, 2, 4, 8`)

- **Methodology & Experimental Isolation:**
  - **Target CPU:** Isolated on **CPU 1** (`affinity = 1ULL << 1`). CPU 0 acts only as the external launcher and reaper after the experiment completes, never acquiring `rq_locks[1]` during measurement.
  - **Clean-State & Reaping Verification (`wait_thread_reaped` & `wait_cpu_clean`):** Before and after every queue-depth experiment $K \in \{1, 2, 4, 8\}$, the harness polls every created thread's `t->tid` until `__atomic_load_n(&t->tid, __ATOMIC_ACQUIRE) == 0` (which occurs only inside [`thread_destroy_callback()`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c#L18-L29) upon final `kobject_release` after the thread has switched off its stack and been reaped by `thread_deferred_enqueue()`), and verifies `cld->rq.normal_count == 0`, `cld->rq.bg_count == 0`, `cld->current_thread == NULL`, and `cld->prev_thread == NULL`.
  - **Bounded Competitor Workload (`b3_bounded_compute`):** Each competitor thread $C_1, \dots, C_K$ and the target thread $T$ executes `2,000` iterations of a 64-bit LCG arithmetic workload (`acc = acc * 6364136223846793005ULL + 1442695040888963407ULL`, folded into an atomic sink so the compiler cannot dead-code-eliminate the loop) before yielding via `scheduler_yield(false)`.
  - **Exact Same-CPU Measurement Boundaries (5 Warm-Up Rounds + $N = 32$ Measured Rounds per Depth):**
    1. **Sub-Metric 3A — Immediate Scheduler Dispatch Latency ($L_{\text{disp}}(K) = t_{\text{disp}} - t_{\text{prev\_yield}}$):**
       - **Start event ($t_{\text{prev\_yield}}$):** `rdtsc` recorded on **CPU 1** by the outgoing competitor thread immediately before calling `scheduler_yield(false)` to switch to `target`, guarded by an atomic handshake flag `b3_yield_in_progress = 1` so any round interrupted mid-compute by an asynchronous timer tick (`timer_interrupt_handler`) is detected and repeated cleanly.
       - **End event ($t_{\text{disp}}$):** `rdtsc` recorded on **CPU 1** by `target` immediately upon returning from `scheduler_yield(false)` (after `rq_update_clock_locked`, `rq_dequeue_normal`, `thread_switch`, and `thread_deferred_enqueue`'s sorted linked-list re-insertion of the outgoing thread into `rq->normal_head`).
    2. **Sub-Metric 3B — Full Runqueue Turnaround Wait Latency ($L_{\text{turn}}(K) = t_{\text{disp}} - t_{\text{enq}}$):**
       - **Start event ($t_{\text{enq}}$):** `rdtsc` recorded on **CPU 1** by `target` immediately before calling `scheduler_yield(false)` to enter the $K$-competitor runqueue.
       - **End event ($t_{\text{disp}}$):** `rdtsc` recorded on **CPU 1** when `target` is next dispatched after the runnable competitors ahead of it in `rq->normal_head` have executed their bounded 2,000-iteration compute slices.
  - **Two Experimental Modes Evaluated (`task-17526`):**
    - **Mode 3-I (Per-Round Initial `vruntime` Epoch Alignment):** Before `target` yields at `t_enq`, the `vruntime` of all $K$ runnable competitors in `rq->normal_head` is aligned to `target`'s estimated post-slice `vruntime - 500` so that `target` inserts behind the $K$ competitors in `rq_enqueue_normal` ([`scheduler.c:44`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L44)) rather than skipping competitors that accumulated large `vruntime` during prior-round QEMU host vCPU stalls.
    - **Mode 3-II (Unadjusted Free-Running Vruntime Turnaround):** Runs continuous rounds without epoch alignment between rounds, measuring natural `vruntime` debt catch-up when a competitor suffers a QEMU host OS preemption stall.

- **Raw Results (`task-17526`, $N = 32$ post-warmup samples per depth; summary statistics computed in-kernel across all 32 samples, first 8 raw samples `[0..7]` emitted to serial):**

| Mode | Queue Depth $K$ | Measured Comp Slices / Round | Sub-Metric | Mean (cycles) | Median (cycles) | Min (cycles) | Max (cycles) | StdDev (cycles) | Raw Samples `[0..7]` of 32 (cycles) |
| :--- | :---: | :---: | :--- | ---: | ---: | ---: | ---: | ---: | :--- |
| **Mode 3-I** *(Aligned Initial Epoch)* | **$K = 1$** | `1.000` (42 total) | **3A Dispatch** | **5,495** | **5,353** | 5,025 | 7,557 | 469 | `5250, 7557, 5915, 5358, 5293, 5481, 5414, 5457` |
| | | | **3B Turnaround** | **32,270** | **31,637** | 28,218 | 39,765 | 2,163 | `31313, 39765, 34185, 32023, 31824, 32037, 31926, 31672` |
| | **$K = 2$** | `2.250` (86 total) | **3A Dispatch** | **5,929** | **5,419** | 5,146 | 8,786 | 1,045 | `5419, 5416, 5282, 5323, 5289, 8786, 6475, 5420` |
| | | | **3B Turnaround** | **82,814** | **57,666** | 49,907 | 694,461 | 111,641 | `57782, 57365, 61624, 57639, 57518, 694461, 56200, 58296` |
| | **$K = 4$** | `3.750` (145 total) | **3A Dispatch** | **13,990** | **5,775** | 4,966 | 237,953 | 40,274 | `5794, 5343, 5963, 5655, 5708, 5307, 7537, 5926` |
| | | | **3B Turnaround** | **139,467** | **114,272** | 100,129 | 316,100 | 58,226 | `119893, 110218, 118771, 106484, 114898, 109468, 272736, 109730` |
| | **$K = 8$** | `7.500` (366 total) | **3A Dispatch** | **24,357** | **6,073** | 5,256 | 479,520 | 83,818 | `112537, 6246, 9368, 6370, 5273, 6599, 6726, 5459` |
| | | | **3B Turnaround** | **260,454** | **227,310** | 201,519 | 533,506 | 71,793 | `300200, 217720, 260012, 224895, 214545, 361437, 298630, 215565` |
| **Mode 3-II** *(Free-Running Vruntime)* | **$K = 1$** | `1.000` (38 total) | **3A Dispatch** | **5,412** | **5,276** | 4,944 | 8,245 | 570 | `5338, 5444, 5037, 5007, 5159, 5161, 5098, 5864` |
| | | | **3B Turnaround** | **31,797** | **31,490** | 24,064 | 39,564 | 2,212 | `31480, 31633, 30986, 31111, 30950, 31165, 30972, 24064` |
| | **$K = 2$** | `1.687` (86 total) | **3A Dispatch** | **5,799** | **5,369** | 4,832 | 11,171 | 1,348 | `5197, 5023, 4903, 4840, 4973, 4832, 8906, 6229` |
| | | | **3B Turnaround** | **61,202** | **32,748** | 30,469 | 616,182 | 102,390 | `31098, 30979, 30597, 30733, 30774, 30469, 616182, 36032` |
| | **$K = 4$** | `3.218` (173 total) | **3A Dispatch** | **5,820** | **5,371** | 4,928 | 9,049 | 1,084 | `6183, 5149, 5287, 7975, 5061, 5100, 5025, 5280` |
| | | | **3B Turnaround** | **111,228** | **96,682** | 32,256 | 311,617 | 57,120 | `59369, 57603, 103167, 311617, 59211, 82461, 82196, 32256` |
| | **$K = 8$** | `10.656` (577 total) | **3A Dispatch** | **6,981** | **5,742** | 5,094 | 26,086 | 3,748 | `5203, 6112, 5313, 7674, 11139, 5963, 5094, 5315` |
| | | | **3B Turnaround** | **420,226** | **186,517** | 89,447 | 3,407,562 | 765,638 | `162305, 377603, 111194, 368612, 162810, 153113, 166075, 161384` |

*(Additional verification runs in `task-17502` and `task-17510` yielded consistent monotonic scaling; e.g. `task-17502` Median Dispatch: `5,375` at $K=1$, `5,610` at $K=2$, `5,717` at $K=4$, `6,010` at $K=8$; Median Turnaround: `31,513` at $K=1$, `55,337` at $K=2$, `82,792` at $K=4$, `195,060` at $K=8$ cycles.)*

- **Interpretation & Adversarial Audit Limitations:**
  1. **Monotonic Deferred-Enqueue Traversal Overhead (`3A Dispatch Latency`):** Across tested depths $K \in \{1, 2, 4, 8\}$, median dispatch latency increases monotonically (`5,353` $\to$ `5,419` $\to$ `5,775` $\to$ `6,073` cycles in Mode 3-I; `5,276` $\to$ `5,369` $\to$ `5,371` $\to$ `5,742` cycles in Mode 3-II), adding ~`67–103` cycles per queued thread node consistent with the sorted singly-linked list traversal in `rq_enqueue_normal` ([`scheduler.c:44-46`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L44-L46)) executed inside `thread_deferred_enqueue()` prior to `thread_switch()` returning. Because only four discrete queue depths ($K \in \{1, 2, 4, 8\}$) were sampled, this establishes empirical monotonicity across the tested range rather than a formal asymptotic proof.
  2. **Monotonic Turnaround Scaling (`3B Turnaround Wait`):** In Mode 3-I, median turnaround wait scales proportionally with $K$: `31,637` ($K=1$) $\to$ `57,666` ($K=2$, $1.82\times$) $\to$ `114,272` ($K=4$, $3.61\times$) $\to$ `227,310` ($K=8$, $7.18\times$) cycles (~`28,000–31,000` cycles per competing thread slice = ~`22,500–25,500` cycles for 2,000 LCG ALU operations + ~`5,500` cycles per context switch). Minimum turnaround also increases strictly monotonically (`28,218` $\to$ `49,907` $\to$ `100,129` $\to$ `201,519` cycles).
  3. **Why Mode 3-I Measured Slices/Round (`1.000, 2.250, 3.750, 7.500`) and Parametric `3A` StdDev (`40,274` at $K=4$, `83,818` at $K=8$) Deviate from Exact $K$:** In `b3_target_worker`, `now_est = bench_rdtsc()` is read before `t_enq` and before `scheduler_yield(false)` acquires `rq_locks[1]` and reads `now = read_tsc()`. When a QEMU host vCPU preemption stall occurs between `now_est` and `now = read_tsc()`, or when a periodic LAPIC timer interrupt (`is_tick = true`) preempts a competitor mid-slice, the number of competitor slices in that round shifts slightly from $K$ (`2.250` at $K=2$, `3.750` at $K=4$, `7.500` at $K=8$). Likewise, a single QEMU host vCPU stall occurring on CPU 1 *between* an outgoing competitor's `t_prev_yield` and `target`'s `t_disp` (e.g., `237,953` cycles at $K=4$ or `479,520` cycles at $K=8$, visible in sample `[0] = 112537` at $K=8$) inflates the parametric `Mean` and `StdDev` over $N=32$ samples while leaving the non-parametric `Median` (`5,353` $\to$ `5,419` $\to$ `5,775` $\to$ `6,073` cycles) unaffected.
  4. **Virtualization `vruntime` Debt Shift in Mode 3-II:** Because `rq_update_clock_locked` reads wall-clock `rdtsc`, when the host OS preempts QEMU vCPU 1 for 200k–600k cycles while a competitor $C_j$ is `THREAD_STATE_RUNNING`, that entire host stall is charged to `$C_j\to\text{vruntime}$`. In unadjusted free-running Mode 3-II, `$C_j$` is then skipped on subsequent rounds (`Measured Slices/Round = 1.687` at $K=2$, `3.218` at $K=4`) until the unstalled threads' `vruntime`s catch up.
  5. **Serial Log Preview Limitation:** Only the first 8 raw samples (`Raw Samples [0..7]`) out of $N=32$ were printed over serial; the 32-sample summary statistics (`Mean`, `Median`, `Min`, `Max`, `StdDev`) were computed in-kernel by `bench_compute_stats()`.
- **Verdict:** **PASS WITH LIMITATIONS — phase scope met, documented metrics remain limited**.

---

#### 6.3 Corrected Metrics 5A & 5B: Timer-Preempted Equal-Weight & Weighted Fairness

- **Methodology & Experimental Isolation:**
  - **Target CPU & Workload:** Workers are pinned to **CPU 1** (`1ULL << 1`) and execute a pure CPU-bound loop (`while (!__atomic_load_n(&b5_stop, __ATOMIC_RELAXED)) { iters++; __asm__ volatile("pause"); }`) with **zero voluntary `scheduler_yield(false)` calls**. Preemption is driven strictly by periodic LAPIC timer interrupts (`timer_interrupt_handler`, vector 32, initial count `200,000`).
  - **Measurement Window & Pacing:** CPU 0 waits until the first worker begins executing on CPU 1 (`b5_started == 1`), then measures a hardware TSC window on CPU 0 of **`80,000,000` cycles per run** for 5A (~145 timer ticks per run) and **`100,000,000` cycles per run** for 5B (~180 timer ticks per run) before setting `b5_stop = 1`.
  - **Final-Slice Accounting Flush & Reaping Verification:** Upon observing `b5_stop == 1`, each worker executes `scheduler_yield(true)` while still `THREAD_STATE_RUNNING`, forcing `rq_update_clock_locked` (`scheduler.c:895`) to flush its final in-flight execution slice (`now - exec_start`) into `self->runtime_total` before `thread_return_handler()` transitions the thread to `THREAD_STATE_DEAD`. Between each of the $R = 3$ repetitions, CPU 0 verifies complete reaping (`wait_thread_reaped` -> `tid == 0` and `wait_cpu_clean(1)`).
  - **Formulas:**
    $$\text{Ratio}_{A/B} = \frac{R_A}{R_B}, \qquad \text{Share}_X (\%) = \frac{R_X}{\sum_i R_i} \times 100\%, \qquad \text{Normalized Ratio}_{X/C} = \frac{R_X}{R_C}$$

- **Empirical Results — 5A: Equal-Weight Fairness (`W_A = 1024, W_B = 1024`, Ideal Ratio = `1.000`, Ideal Share = `50.000% : 50.000%`):**

| Dataset / Run | Thread A `runtime_total` (cycles) | Thread A Share (%) | Thread A Ticks / Switches | Thread B `runtime_total` (cycles) | Thread B Share (%) | Thread B Ticks / Switches | Observed Ratio $A/B$ | Deviation from Ideal `1.000` |
| :--- | ---: | ---: | :---: | ---: | ---: | :---: | :---: | :---: |
| **Suite Run D (`task-17526`) — Rep 1** | 40,259,514 | 50.071% | 74 / 65 | 40,144,736 | 49.928% | 74 / 64 | **1.002** (`1.00286`) | $+0.286\%$ |
| **Suite Run D (`task-17526`) — Rep 2** | 40,006,987 | 50.018% | 75 / 63 | 39,977,920 | 49.981% | 71 / 63 | **1.000** (`1.00073`) | $+0.073\%$ |
| **Suite Run D (`task-17526`) — Rep 3** | 39,687,497 | 49.824% | 71 / 66 | 39,966,480 | 50.175% | 74 / 66 | **0.993** (`0.99302`) | $-0.698\%$ |
| **Suite Run D Summary ($\times 1000$)** | — | **49.971%** | — | — | **50.028%** | — | **Mean: `0.998` \| Median: `1.000` \| Min: `0.993` \| Max: `1.002` \| StdDev: `0.003`** | **Max Dev: `0.698%`** |
| *Suite Run C (`task-17510`) — 3 Reps* | *40.06M / 39.73M / 39.96M* | *49.89% / 49.79% / 50.06%* | *71 / 69 / 73* | *40.23M / 40.07M / 39.87M* | *50.11% / 50.21% / 49.94%* | *74 / 73 / 74* | *`0.995`, `0.991`, `1.002` (Mean `0.996`, StdDev `0.004`)* | *Max Dev: `0.90%`* |
| *Suite Run B (`task-17502`) — 3 Reps* | *40.19M / 39.86M / 39.96M* | *50.24% / 49.95% / 49.66%* | *69 / 73 / 73* | *39.80M / 39.94M / 40.51M* | *49.76% / 50.05% / 50.34%* | *76 / 73 / 73* | *`1.009`, `0.997`, `0.986` (Mean `0.997`, StdDev `0.009`)* | *Max Dev: `1.35%`* |
| *Suite Run A (`task-17492`) — 3 Reps* | *40.09M / 39.81M / 39.91M* | *50.00% / 49.72% / 50.00%* | *74 / 70 / 72* | *40.08M / 40.26M / 39.91M* | *50.00% / 50.28% / 50.00%* | *73 / 76 / 73* | *`1.000`, `0.988`, `1.000` (Mean `0.996`, StdDev `0.005`)* | *Max Dev: `1.12%`* |

- **Empirical Results — 5B: Weighted Fairness (`W_A = 2048, W_B = 1024, W_C = 512`, Ideal Ratio = `4.000 : 2.000 : 1.000`, Ideal Shares = `57.143% : 28.571% : 14.286%`):**

| Dataset / Run | Thread A (`2048`) Runtime & Share | Thread B (`1024`) Runtime & Share | Thread C (`512`) Runtime & Share | Ticks (`A : B : C`) | Final `vruntime` (`A / B / C`) | Normalized Ratio `A/C : B/C : C/C` | Share Deviation (`A / B / C` vs Ideal) |
| :--- | :--- | :--- | :--- | :---: | :--- | :---: | :---: |
| **Suite Run D (`task-17526`) — Rep 1** | `56,603,102` (**56.627%**) | `28,828,735` (**28.841%**) | `14,524,592` (**14.530%**) | `100 : 52 : 29` | `6,938,796,868` / `6,939,324,077` / `6,939,544,526` | **`3.897 : 1.984 : 1.000`** | `-0.516% / +0.270% / +0.244%` |
| **Suite Run D (`task-17526`) — Rep 2** | `56,508,298` (**56.721%**) | `28,577,625` (**28.685%**) | `14,537,496` (**14.592%**) | `101 : 54 : 26` | `7,313,297,481` / `7,313,620,987` / `7,314,118,354` | **`3.887 : 1.965 : 1.000`** | `-0.422% / +0.114% / +0.306%` |
| **Suite Run D (`task-17526`) — Rep 3** | `57,057,776` (**57.187%**) | `28,499,024` (**28.563%**) | `14,216,708` (**14.248%**) | `103 : 53 : 25` | `7,672,166,190` / `7,672,136,352` / `7,672,070,744` | **`4.013 : 2.004 : 1.000`** | `+0.044% / -0.008% / -0.038%` |
| **Suite Run D Summary** | **Mean: `56.845%`** (Med `56.721%`, Min `56.627%`, Max `57.187%`, SD `0.244%`) | **Mean: `28.696%`** (Med `28.685%`, Min `28.563%`, Max `28.841%`, SD `0.113%`) | **Mean: `14.456%`** (Med `14.530%`, Min `14.248%`, Max `14.592%`, SD `0.149%`) | `~101 : 53 : 27` | Converged within `< 1` tick | **Mean: `3.932 : 1.984 : 1.000`** | **Mean Error: `-0.298% / +0.125% / +0.170%`** |
| *Suite Run C (`task-17510`) — 3 Reps* | *Mean: `56.950%` (SD `0.207%`)* | *Mean: `28.474%` (SD `0.026%`)* | *Mean: `14.573%` (SD `0.215%`)* | *`101 : 53 : 28`* | *Converged within `< 1` tick* | *`3.861:1.937:1`, `3.852:1.928:1`, `4.011:1.996:1`* | *Mean Error: `-0.193% / -0.097% / +0.287%`* |
| *Suite Run B (`task-17502`) — 3 Reps* | *Mean: `56.960%` (SD `0.075%`)* | *Mean: `28.638%` (SD `0.079%`)* | *Mean: `14.399%` (SD `0.142%`)* | *`100 : 54 : 27`* | *Converged within `< 1` tick* | *`3.901:1.956:1`, `4.008:2.016:1`, `3.957:1.994:1`* | *Mean Error: `-0.183% / +0.067% / +0.113%`* |
| *Suite Run A (`task-17492`) — 3 Reps* | *Mean: `56.966%` (SD `0.012%`)* | *Mean: `28.636%` (SD `0.103%`)* | *Mean: `14.396%` (SD `0.091%`)* | *`103 : 52 : 27`* | *Converged within `< 1` tick* | *`3.969:2.000:1`, `3.923:1.961:1`, `3.978:2.006:1`* | *Mean Error: `-0.177% / +0.065% / +0.110%`* |

- **Quantitative Deviation Analysis:**
  1. Across all 12 equal-weight runs (`4 boots × 3 repetitions`), observed $A/B$ ratios fall within `[0.986, 1.009]` with a maximum deviation of **`1.35%`** (and **`0.698%`** in final Suite Run D), well inside the $\pm 5.0\%$ (`[0.950, 1.050]`) theoretical bound in [`PHASE-051-understanding.md`](file:///c:/Users/tahas/Caelum/docs/phases/PHASE-051-understanding.md#L126).
  2. Across all 12 weighted runs (`4 boots × 3 repetitions`), observed CPU shares converge tightly to the ideal $4:2:1$ shares (`57.143% : 28.571% : 14.286%`), with mean share errors of **`< 0.30%`** across every boot.
  3. Why does the remaining ~`0.1%–0.5%` quantization deviation exist? Because preemption occurs at discrete periodic LAPIC timer ticks (`~550,000` TSC cycles per tick, ~`180` ticks per `100,000,000`-cycle window). A single tick at the boundary of the `100,000,000`-cycle window represents $\frac{550,000}{100,000,000} \approx 0.55\%$ of total window runtime. As shown by the final `vruntime` column (`6,938,796,868` vs `6,939,324,077` vs `6,939,544,526`), the scheduler tracks virtual time across all three weight classes to within a single timer-tick quantum.
- **Verdict:** **5A: `PASS — independently substantiated`**; **5B: `PASS WITH LIMITATIONS — phase scope met, documented metrics remain limited`** (discrete timer-tick quantization boundary of ~`0.55%` per tick over 100M cycles).

---

#### 6.4 Corrected Metric 7: Actual Wall-Clock CPU Utilization (`4 CPUs`)

- **Methodology & Experimental Isolation:**
  - **Exact Measurement Boundaries:** On each active CPU $c$, after passing an atomic multi-CPU readiness barrier (`b7_ready_count`), the pinned worker disables interrupts briefly (`cli`), calls `scheduler_yield(true)` to flush pre-window runtime (`rq_update_clock_locked` sets `self->exec_start = now_0` and updates `self->runtime_total = rt_start`), and atomically captures:
    $$t_{\text{start}, c} = \text{self}\to\text{exec\_start}, \qquad \text{rt}_{\text{start}, c} = \text{self}\to\text{runtime\_total}$$
    before re-enabling interrupts (`sti`). At the end of the `50,000,000`-cycle window, the worker masks interrupts (`cli`), calls `scheduler_yield(true)` to flush its final in-flight slice up to `now_M`, and atomically captures:
    $$\text{rt}_{\text{end}, c} = \text{self}\to\text{runtime\_total}, \qquad t_{\text{end}, c} = \text{bench\_rdtsc}()$$
    before re-enabling interrupts (`sti`). Because `IF=0` across the flush and snapshot reads, no timer interrupt can interleave between `rq_update_clock_locked()` and the boundary reads, guaranteeing $0 \le \Delta R_{\text{worker}, c} < \Delta T_{\text{wall}, c}$ on every CPU.
  - **Formulas:**
    $$\Delta R_{\text{worker}, c} = \text{rt}_{\text{end}, c} - \text{rt}_{\text{start}, c}, \qquad \Delta T_{\text{wall}, c} = t_{\text{end}, c} - t_{\text{start}, c}$$
    $$U_c (\%) = \frac{\Delta R_{\text{worker}, c}}{\Delta T_{\text{wall}, c}} \times 100\%, \qquad U_{\text{agg}} (\%) = \frac{\sum_{c=0}^{3} \Delta R_{\text{worker}, c}}{\sum_{c=0}^{3} \Delta T_{\text{wall}, c}} \times 100\%$$
  - **Elimination of Observer Distortion (`7A`):** In Configuration 7A (4 workers on CPUs 0, 1, 2, 3), `benchmark_master_thread` on CPU 0 demotes itself to `SCHED_CLASS_BACKGROUND` before yielding to Worker 0 (`SCHED_CLASS_NORMAL`). Because `NORMAL` strictly starves `BACKGROUND` ([`scheduler.c:931-946`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L931-L946)), `benchmark_master_thread` is never scheduled during Worker 0's execution and automatically resumes only when Worker 0 exits. Worker 0 samples `b7_master_ptr->runtime_total` at `t_start` and `t_end` to verify that observer runtime during the window is strictly `0` cycles.
  - **Three Workload Configurations Tested ($R = 3$ Repetitions Each, `50,000,000` Cycles/Window):**
    - **Configuration 7A (4-CPU Full Saturation — Ideal `100.000%`):** 4 `SCHED_CLASS_NORMAL` workers pinned to CPUs 0, 1, 2, and 3 (`100%` duty on all 4 CPUs; Master on CPU 0 in `SCHED_CLASS_BACKGROUND`).
    - **Configuration 7B (4-CPU Spatial Half-Load — Ideal `50.000%`):** 2 `SCHED_CLASS_NORMAL` workers pinned to CPUs 1 and 2 (`100%` duty); `0` workers on CPU 3 (`100%` kernel `hlt` idle with `current_thread == NULL`) and `0` workers on CPU 0 (Master waiting in `sti; hlt`, tracked separately).
    - **Configuration 7C (4-CPU Spatial + Temporal Graded Duty-Cycle — Ideal `37.500%`):** Worker 1 on CPU 1 runs for `100%` of the window (`50,000,000` cycles); Worker 2 on CPU 2 runs for `50%` of the window (`25,000,000` cycles) and exits cleanly via `thread_reap_and_halt()`, leaving CPU 2 in `hlt` on `graveyard_stack_top` (`current_thread == NULL`) for the remaining `50%` of the window; CPUs 0 and 3 run `0` workers (`0.000%` worker utilization).

- **Empirical Results (`task-17526`, 3 Runs per Configuration):**

| Config | Run | CPU 0 Worker / Wall (`Util %`) | CPU 1 Worker / Wall (`Util %`) | CPU 2 Worker / Wall (`Util %`) | CPU 3 Worker / Wall (`Util %`) | Observer Runtime on CPU 0 | Aggregate 4-CPU Worker Utilization |
| :--- | :---: | :--- | :--- | :--- | :--- | :--- | :---: |
| **7A: 4-CPU Full Saturation** *(Ideal: ~100%)* | **Run 1** | `50,122,299 / 50,134,281` (**99.976%**, 90 ticks) | `50,031,506 / 50,033,120` (**99.996%**, 89 ticks) | `50,032,070 / 50,033,636` (**99.996%**, 90 ticks) | `50,136,987 / 50,138,282` (**99.997%**, 90 ticks) | **`0` cycles** | **99.991%** |
| | **Run 2** | `50,002,616 / 50,005,777` (**99.993%**, 89 ticks) | `50,002,276 / 50,004,354` (**99.995%**, 88 ticks) | `50,003,111 / 50,006,096` (**99.994%**, 87 ticks) | `50,002,104 / 50,004,716` (**99.994%**, 89 ticks) | **`0` cycles** | **99.994%** |
| | **Run 3** | `50,050,978 / 50,054,123` (**99.993%**, 90 ticks) | `50,006,267 / 50,009,299` (**99.993%**, 90 ticks) | `50,002,282 / 50,005,506` (**99.993%**, 88 ticks) | `50,005,889 / 50,008,438` (**99.994%**, 90 ticks) | **`0` cycles** | **99.994%** |
| | **Summary** | — | — | — | — | **`0` cycles** | **Mean: `99.993%` \| Med: `99.994%` \| Min: `99.991%` \| Max: `99.994%` \| SD: `0.001%`** |
| **7B: 4-CPU Half-Load (2 Workers)** *(Ideal: 50.000%)* | **Run 1** | `0 / 50,057,990` (**0.000%**) | `50,001,573 / 50,003,590` (**99.995%**) | `50,095,015 / 50,112,391` (**99.965%**) | `0 / 50,057,990` (**0.000%**, 100% HLT) | `51,096,642` cyc (HLT wait) | **49.990%** |
| | **Run 2** | `0 / 50,005,011` (**0.000%**) | `50,002,491 / 50,004,787` (**99.995%**) | `50,002,741 / 50,005,236` (**99.995%**) | `0 / 50,005,011` (**0.000%**, 100% HLT) | `50,388,096` cyc (HLT wait) | **49.997%** |
| | **Run 3** | `0 / 50,005,552` (**0.000%**) | `50,002,650 / 50,005,081` (**99.995%**) | `50,003,414 / 50,006,024` (**99.994%**) | `0 / 50,005,552` (**0.000%**, 100% HLT) | `50,289,719` cyc (HLT wait) | **49.997%** |
| | **Summary** | **0.000%** | **99.995%** | **99.985%** | **0.000% (100% Idle)** | Separated | **Mean: `49.994%` \| Med: `49.997%` \| Min: `49.990%` \| Max: `49.997%` \| SD: `0.003%`** |
| **7C: Graded Duty (100% / 50% / 0% / 0%)** *(Ideal: 37.500%)* | **Run 1** | `0 / 50,015,885` (**0.000%**) | `50,012,420 / 50,015,885` (**99.993%**) | `25,084,353 / 50,015,885` (**50.152%**, +49.85% HLT) | `0 / 50,015,885` (**0.000%**, 100% HLT) | `50,644,318` cyc (HLT wait) | **37.536%** |
| | **Run 2** | `0 / 50,005,106` (**0.000%**) | `50,002,678 / 50,005,106` (**99.995%**) | `25,016,710 / 50,005,106` (**50.028%**, +49.97% HLT) | `0 / 50,005,106` (**0.000%**, 100% HLT) | `50,348,728` cyc (HLT wait) | **37.505%** |
| | **Run 3** | `0 / 50,004,996` (**0.000%**) | `50,002,680 / 50,004,996` (**99.995%**) | `25,032,256 / 50,004,996` (**50.059%**, +49.94% HLT) | `0 / 50,004,996` (**0.000%**, 100% HLT) | `49,626,488` cyc (HLT wait) | **37.513%** |
| | **Summary** | **0.000%** | **99.994%** | **50.080%** | **0.000% (100% Idle)** | Separated | **Mean: `37.518%` \| Med: `37.513%` \| Min: `37.505%` \| Max: `37.536%` \| SD: `0.013%`** |

- **Interpretation & Limitations:**
  - In Configuration 7A, all 4 CPUs sustain **`99.991%–99.994%`** accounted active worker runtime over the wall-clock window, while `benchmark_master_thread` on CPU 0 accumulates **`0` cycles** of observer interference. The remaining `0.006%` (~`2,000–3,000` cycles out of `50,000,000`) is the exact elapsed time between `now = read_tsc()` inside the final `scheduler_yield(true)` and `t_end = bench_rdtsc()` after `spinlock_release(&rq_locks[c])`.
  - Configurations 7B and 7C confirm that the scheduler's `runtime_total` accounting accurately tracks both spatial idle cores (`0.000%` on CPU 3, yielding **`49.994%`** aggregate utilization in 7B vs `50.000%` ideal) and temporal partial-window duty cycles (`50.080%` on CPU 2 after exiting to the graveyard `hlt` loop halfway through the window, yielding **`37.518%`** aggregate utilization in 7C vs `37.500%` ideal).
  - **Architectural & Denominator Limitation:** Because Caelum idles CPUs with `cld->current_thread == NULL` on `graveyard_stack_top` rather than dispatching a dedicated per-CPU `idle_thread` (`thread_t`), idle CPUs (`CPU 3` in 7B/7C and `CPU 2` during its second-half `hlt` phase in 7C) do not execute a worker thread that stamps `t_end` at the end of the window. Therefore, the harness assigns the active worker's wall-clock window (`avg_active_wall = (wall_1 + wall_2) / 2` in 7B, and full-window `wall_1` in 7C) as $\Delta T_{\text{wall}, c}$ for those idle/partial-idle CPUs while separately measuring CPU 0's `sti; hlt` wall window (`t1_cpu0 - t0_cpu0`).
- **Verdict:** **PASS WITH LIMITATIONS — phase scope met, documented metrics remain limited**.

---

### 7. Final Independent Adversarial Audit (Arithmetic Recomputation & Production Source Audit)

An independent adversarial audit was performed across all retained transcript evidence and the current production source tree:

1. **Independent Arithmetic Recomputation Verification:**
   - **Metric 4 (Throughput):** Verified $\lfloor \frac{104 \times 10^6}{1,134,622} \rfloor = 91$ (Run 1) and $\lfloor \frac{100 \times 10^6}{1,458,918} \rfloor = 68$ (Run 2) switches/Mcycles.
   - **Metric 5A (Equal-Weight `1024:1024`, `task-17526`):**
     - Rep 1: $\frac{40,259,514}{40,144,736} = 1.002859$ (`1.002`), shares $\frac{40,259,514}{80,404,250} = 50.07137\%$ (`50.071%`) and $49.92862\%$ (`49.928%`).
     - Rep 2: $\frac{40,006,987}{39,977,920} = 1.000727$ (`1.000`), shares $\frac{40,006,987}{79,984,907} = 50.01817\%$ (`50.018%`) and $49.98182\%$ (`49.981%`).
     - Rep 3: $\frac{39,687,497}{39,966,480} = 0.993019$ (`0.993`), shares $\frac{39,687,497}{79,653,977} = 49.82487\%$ (`49.824%`) and $50.17512\%$ (`50.175%`).
     - Summary ($\times 1000$ integer arithmetic): $\lfloor \frac{1002 + 1000 + 993}{3} \rfloor = 998$ (`0.998`), Median `1.000`, Min `0.993`, Max `1.002`, $\lfloor \sqrt{\frac{4^2 + 2^2 + (-5)^2}{3}} \rfloor = \lfloor \sqrt{15} \rfloor = 3$ (`0.003`).
   - **Metric 5B (Weighted `2048:1024:512`, `task-17526`):**
     - Rep 1: $\sum R = 99,956,429$; shares `56.627% : 28.841% : 14.530%`; ratios $A/C = 3.89705$ (`3.897`), $B/C = 1.98482$ (`1.984`).
     - Rep 2: $\sum R = 99,623,419$; shares `56.721% : 28.685% : 14.592%`; ratios $A/C = 3.88707$ (`3.887`), $B/C = 1.96578$ (`1.965`).
     - Rep 3: $\sum R = 99,773,508$; shares `57.187% : 28.563% : 14.248%`; ratios $A/C = 4.01343$ (`4.013`), $B/C = 2.00461$ (`2.004`).
     - Recomputed 3-run integer summary stats on `share_x_milli`:
       - Thread A: $\lfloor \frac{56627 + 56721 + 57187}{3} \rfloor = 56845$ (`56.845%`), Med `56.721%`, $\lfloor \sqrt{\frac{218^2 + 124^2 + 342^2}{3}} \rfloor = \lfloor \sqrt{59956} \rfloor = 244$ (`0.244%`).
       - Thread B: $\lfloor \frac{28841 + 28685 + 28563}{3} \rfloor = 28696$ (`28.696%`), Med `28.685%`, $\lfloor \sqrt{\frac{145^2 + 11^2 + 133^2}{3}} \rfloor = \lfloor \sqrt{12945} \rfloor = 113$ (`0.113%`).
       - Thread C: $\lfloor \frac{14530 + 14592 + 14248}{3} \rfloor = 14456$ (`14.456%`), Med `14.530%`, $\lfloor \sqrt{\frac{74^2 + 136^2 + 208^2}{3}} \rfloor = \lfloor \sqrt{22412} \rfloor = 149$ (`0.149%`).
   - **Metric 6 (Scalability):** Verified Run 1 speedups (`1.881x` on 2 CPUs, `1.308x` on 4 CPUs) and Run 2 speedups (`0.719x` on 2 CPUs, `1.971x` on 4 CPUs).
   - **Metric 7 (CPU Utilization, `task-17526`):**
     - 7A: Run 1 $\lfloor \frac{200,322,862 \times 100,000}{200,339,319} \rfloor = 99,991$ (`99.991%`); Run 2 $\lfloor \frac{200,010,107 \times 100,000}{200,020,943} \rfloor = 99,994$ (`99.994%`); Run 3 $\lfloor \frac{200,065,416 \times 100,000}{200,077,366} \rfloor = 99,994$ (`99.994%`); Mean `99.993%`, Med `99.994%`, SD `0.001%`.
     - 7B: Run 1 $\lfloor \frac{100,096,588 \times 100,000}{200,231,961} \rfloor = 49,990$ (`49.990%`); Run 2 $\lfloor \frac{100,005,232 \times 100,000}{200,020,045} \rfloor = 49,997$ (`49.997%`); Run 3 $\lfloor \frac{100,006,064 \times 100,000}{200,022,209} \rfloor = 49,997$ (`49.997%`); Mean `49.994%`, Med `49.997%`, SD `0.003%`.
     - 7C: Run 1 $\lfloor \frac{75,096,773 \times 100,000}{200,063,540} \rfloor = 37,536$ (`37.536%`); Run 2 $\lfloor \frac{75,019,388 \times 100,000}{200,020,424} \rfloor = 37,505$ (`37.505%`); Run 3 $\lfloor \frac{75,034,936 \times 100,000}{200,019,984} \rfloor = 37,513$ (`37.513%`); Mean `37.518%`, Med `37.513%`, SD `0.013%`.
2. **Adversarial Production Source Audit:**
   - Audited [`kernel/core/scheduler.c`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c) (lines 1–1,197), [`kernel/core/thread.c`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c) (lines 1–359), [`kernel/include/thread.h`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h) (lines 1–85), [`kernel/arch/x86_64/switch.S`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/switch.S) (lines 1–132), [`kernel/arch/x86_64/smp.c`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.c) (lines 1–346), [`kernel/arch/x86_64/smp.h`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.h) (lines 1–129), and [`build.sh`](file:///c:/Users/tahas/Caelum/build.sh) (lines 1–186).
   - Confirmed **0 production defects** and **0 dormant benchmark hooks, flags, globals, or declarations** in the repository.

---

### 8. Temporary Infrastructure Deletion, Clean Build & Production Verification

Following the completion of the targeted benchmark methodology correction runs and again during the final independent adversarial audit, all temporary benchmark code and build hooks were verified absent and fresh production builds and QEMU boots were executed:

1. **Temporary Files Physically Deleted & Verified Absent:**
   - `Test-Path kernel/core/test_bench_sched.c` $\to$ `False`
   - `Test-Path test_bench_sched.o` $\to$ `False`
   - `git grep -i "test_bench_sched|run_scheduler_benchmarks" -- kernel/ build.sh` $\to$ `0` matches (exit code `1`).
2. **Production Build & Source Files Unmodified:**
   - [`build.sh`](file:///c:/Users/tahas/Caelum/build.sh), [`kernel/arch/x86_64/smp.c`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.c), [`kernel/core/scheduler.c`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c), [`kernel/core/thread.c`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c), and [`kernel/include/thread.h`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h) are 100% unmodified relative to `HEAD` (`git diff` across `kernel/` and `build.sh` is empty).
3. **Fresh Clean Production Build from Source (`task-17600`):**
   - Compiled all kernel objects and linked `caelum.elf` / `caelum.iso` (`1,930 sectors`) in Ubuntu WSL with **0 errors and 0 warnings** (`caelum.elf`, `iso_root/caelum.elf`, and all tracked `.o` files are byte-for-byte identical to `HEAD`).
4. **Fresh 4-vCPU UMA & 2-Node NUMA Production QEMU Verification:**
   - **4-vCPU UMA Boot (`-M q35 -smp 4 -m 512M -bios /usr/share/ovmf/OVMF.fd`):** Output verified (`CAELUM MEMORY INIT SUCCESS`, `CAELUM NUMA INIT SUCCESS`, `CAELUM PMM INIT SUCCESS`, `CAELUM SLAB INIT SUCCESS`, `FOUND XSDT`, `FOUND MADT (APIC)`, `FOUND CPU LAPIC ID: 0..3`, `CAELUM ACPI INIT SUCCESS`, `SMP CPU COUNT: 0x0000000000000004`, `AP STARTED, LAPIC ID: 1..3`, `CAELUM SMP INIT SUCCESS`, `CAELUM BOOT STAGE SUCCESS`) with 0 panics, faults, or deadlocks.
   - **2-Node NUMA Boot (`-bios /usr/share/ovmf/OVMF.fd -cdrom caelum.iso -m 256M -smp 4 -object memory-backend-ram,size=128M,id=m0 -object memory-backend-ram,size=128M,id=m1 -numa node,nodeid=0,memdev=m0,cpus=0-1 -numa node,nodeid=1,memdev=m1,cpus=2-3`):** Output verified (`CAELUM MEMORY INIT SUCCESS`, `CAELUM NUMA INIT SUCCESS`, `CAELUM PMM INIT SUCCESS`, `CAELUM SLAB INIT SUCCESS`, `FOUND SRAT`, `SRAT NODES DISCOVERED: 0x0000000000000002`, `CAELUM ACPI INIT SUCCESS`, `SMP CPU COUNT: 0x0000000000000004`, `AP STARTED, LAPIC ID: 1..3`, `CAELUM SMP INIT SUCCESS`, `CAELUM BOOT STAGE SUCCESS`) with 0 panics, faults, or deadlocks.
5. **Repository Cleanliness Verification (`git diff --check`, `git status`, `git diff --stat`):**
   - Tracked runtime/ISO outputs (`caelum.iso`, `qemu_output.txt`, `qemu_stderr.log`) restored to `HEAD` after QEMU verification so no generated build/runtime artifacts remain dirty.
   - `git diff --check` $\to$ clean (`0` whitespace errors).
   - `git status` $\to$ only [`docs/phases/PHASE-051-report.md`](file:///c:/Users/tahas/Caelum/docs/phases/PHASE-051-report.md) is modified; `0` untracked files (`git ls-files --others --exclude-standard`) remain.

---

### 9. Final Phase Verdict

- **Phase 50 Status:** DEFINITIVELY CLOSED (Preserved unchanged).
- **Phase 51 Status:** **PASS WITH LIMITATIONS — phase scope met, documented metrics remain limited** (All 7 required benchmark areas independently audited and substantiated; all 3 previously inconclusive metrics — Scheduling Latency, Equal/Weighted Fairness, and Actual CPU Utilization — successfully redesigned, executed, and verified; all temporary benchmark infrastructure removed).
- **Phase 52 Status:** **NOT STARTED** (Part IX — Interrupts and Timers has not been started).
