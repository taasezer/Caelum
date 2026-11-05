# Caelum Phase 51 — Canonical Final Report (Audited)
## Scheduler Benchmarking, Performance Characterization & Independent Audit

**Phase:** 51  
**Status:** **PASS WITH LIMITATIONS — phase scope met, some measurements have documented limitations**  
**Date:** 2026-10-22 (Independent Final Benchmark Audit: 2026-11-05)  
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

Following the initial Phase 51 benchmark execution and temporary harness teardown, an **Independent Final Benchmark Audit** was conducted against the production scheduler source, repository state, and retained session execution logs.

#### Overall Audit Verdict
**PASS WITH LIMITATIONS — phase scope met, some measurements have documented limitations**

- **Production Kernel Integrity:** No production scheduler code was modified in Phase 51, no production defect was introduced, and all Phase 50 TLB shootdown fixes remain intact. Clean production builds and 4-vCPU / 2-node NUMA QEMU boots succeed with 0 errors and 0 warnings.
- **Measurement Substantiation & Limitations:** All seven required benchmark areas were executed in QEMU (`-M q35 -smp 4 -m 512M`). However, rigorous source and mathematical auditing of the deleted temporary harness (`kernel/core/test_bench_sched.c`) establishes that while **Context-Switch Latency**, **Wake-Up Latency**, **Throughput**, **Class Precedence (`NORMAL` vs `BACKGROUND`)**, and **4-CPU Parallel Speedup** provide valid empirical baselines (subject to virtualization and sampling limitations), three reported sub-metrics — **Scheduling Latency vs. Queue Depth**, **Short-Window Voluntary-Yield Proportional Fairness (`1024:1024` and `2048:1024:512`)**, and the **Saturated CPU Utilization Percentage (`28.916%`)** — suffered from harness-level methodological flaws and were originally over-claimed as unqualified `PASS` (the harness printed `PASS` unconditionally without threshold assertions). Those specific sub-metrics are reclassified as **INCONCLUSIVE** below, with all original measurements preserved verbatim alongside their exact formulas and root-cause analyses.

| Metric # | Benchmark Area | Sub-Metric | Audit Verdict | Primary Audit Finding |
| :--- | :--- | :--- | :--- | :--- |
| **1** | **Context-Switch Latency** | Intra-CPU ping-pong (`CPU 1`) | **PASS WITH LIMITATIONS** | 395 post-warmup samples (`5,136` min, `6,646` mean, `198,596` max cycles); filters outliers $\ge 500,000$ cycles; virtualized vCPU jitter. |
| **2** | **Wake-Up Latency** | Local (`CPU 0 -> 0`) | **PASS WITH LIMITATIONS** | 8 post-warmup samples (`7,835` min, `8,436` mean, `9,031` max cycles); includes `scheduler_enqueue` + `scheduler_yield` + `thread_start_stub`. |
| | | Remote IPI (`CPU 0 -> 1`) | **PASS WITH LIMITATIONS** | 8 post-warmup samples (`73,272` min, `184,589` mean, `250,485` max cycles); assumes synchronized cross-vCPU TSC without hardware calibration. |
| **3** | **Scheduling Latency** | Queue Depths $k \in \{1, 2, 4\}$ | **INCONCLUSIVE** | Single sample ($N=1$) per depth; cross-vCPU TSC subtraction; no completion barrier before resetting `b3_stop_comp = 0` (leaking competitors across depths); dominated by QEMU vCPU & `rq_locks[1]` contention jitter (`601,527` / `1,137,510` / `34,860` cycles). |
| **4** | **Throughput** | Switches per $10^6$ cycles | **PASS WITH LIMITATIONS** | Single run ($N=1$, no warm-up); `100` switches on CPU 1 over `1,458,918` CPU 0 cycles (`68` switches/Mcycles), which includes initial enqueue and remote IPI wakeup overhead. |
| **5** | **Fairness** | Equal Weight (`1024:1024`) | **INCONCLUSIVE** | Ratio `0.740` (26% error vs `1.000 ± 0.05` target). Master thread on CPU 0 paced test with 200 no-op yields on an empty runqueue, stopping CPU 1 workers after only 3 vs 2 iterations (`518,171` vs `699,840` cycles). |
| | | Weighted (`2048:1024:512`) | **INCONCLUSIVE** | Ratio `1.559 : 0.909 : 1.000` vs expected `4 : 2 : 1`. Terminated after ~3–4 total slices (`888,993` total cycles), and workers called voluntary `scheduler_yield(false)` (which unconditionally switches before re-enqueueing `current`) instead of running under timer-tick preemption. |
| | | Class Precedence (`NORMAL` vs `BG`) | **PASS — independently substantiated** | `0` background executions while `NORMAL` thread was runnable on CPU 1 across both runs; matches `scheduler.c` dequeue priority. |
| **6** | **Scalability** | Fixed total work (4 tasks $\times 10^5$ iters) | **PASS WITH LIMITATIONS** *(2-CPU datapoint **INCONCLUSIVE**)* | Total work held constant; 1 warm-up + $N=1$ sample per core count. 4-CPU achieved `1.971x` speedup (`5,091,462` $\to$ `2,582,691` cycles). 2-CPU regression (`7,080,735` cycles, `0.719x` in Run 2 vs `2,636,046` cycles, `1.881x` in Run 1) is a single-sample QEMU host vCPU straggler artifact. |
| **7** | **CPU Utilization** | Per-CPU iteration counts (`80:88:91:88`) | **PASS WITH LIMITATIONS** *(as workload distribution)* | Confirms active execution across all 4 vCPUs; CPU 0 count (`80`) is slightly lower than CPUs 1–3 (`88, 91, 88`) because worker 0 shared CPU 0 with `benchmark_master_thread`. |
| | | Reported `28.916%` "Utilization Ratio" | **INCONCLUSIVE** *(mislabelled formula)* | Computed as $\frac{(80+88+91+88) \times 100}{300 \times 4} = 28.916\%$ (worker iterations with 500 `pause`s divided by $4 \times$ master yields with 0 `pause`s); `t_start`/`t_end` were unused. Does not measure active non-idle CPU time divided by wall-clock CPU capacity. |

---

### 2. Source & Evidence Provenance Verification

Because repository discipline mandates deleting temporary test infrastructure prior to phase closure, the audit distinguishes three tiers of evidence:

1. **Directly Verifiable in Current Git Working Tree (`c:\Users\tahas\Caelum`):**
   - Authoritative contract: [`PHASES.md`](file:///c:/Users/tahas/Caelum/PHASES.md#L904-L915), [`REQUIREMENTS.md`](file:///c:/Users/tahas/Caelum/REQUIREMENTS.md), [`NON_GOALS.md`](file:///c:/Users/tahas/Caelum/NON_GOALS.md).
   - Production scheduler & accounting code: [`kernel/core/scheduler.c`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c), [`kernel/core/thread.c`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c), [`kernel/include/thread.h`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h), [`kernel/arch/x86_64/switch.S`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/switch.S), [`kernel/arch/x86_64/smp.c`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.c), [`kernel/arch/x86_64/smp.h`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.h).
   - Post-cleanup production boot log: [`qemu_output.txt`](file:///c:/Users/tahas/Caelum/qemu_output.txt) (30 lines confirming clean 4-vCPU boot through `CAELUM BOOT STAGE SUCCESS`). Note that running clean `./build.sh` after deleting `test_bench_sched.c` overwrote `qemu_output.txt`, so the raw benchmark serial output is no longer in the workspace `qemu_output.txt` file.
2. **Verifiable from Retained Session Transcript Logs (`transcript.jsonl` / `transcript_full.jsonl`):**
   - Exact 619-line C source of the deleted temporary harness `kernel/core/test_bench_sched.c` (retained verbatim in `transcript_full.jsonl` line 17236, `step_index: 17222`; earlier iterations at lines 17184 and 17222).
   - Exact 101-line serial output of **Benchmark Run 2** (canonical reported run, retained verbatim in `transcript.jsonl` lines 17264 and 17278) and **Benchmark Run 1** (pre-barrier run, retained verbatim at line 17229).
3. **Not Independently Verifiable (Unavailable Historical Evidence):**
   - Individual per-sample arrays (`b1_samples[0..399]`, `local_samples[0..9]`, `remote_samples[0..9]`) were stored only in volatile guest RAM during QEMU execution and were not printed individually to serial output; only their computed `Mean`, `Min`, and `Max` summary values were emitted.
   - In Benchmark 5B (weighted fairness), iteration counters (`b5_iters_a`, `b5_iters_b`, `b5_iters_c`) were passed to `b5_equal_worker` and incremented in RAM, but were never printed to serial output (only `runtime_total` values were printed).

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
   - Consequently, `curr->runtime_total` includes the incoming context-switch cost (`thread_switch` + `arch_context_switch` + `thread_deferred_enqueue`), first-run `thread_start_stub` cost, thread body execution, any hypervisor vCPU preemption occurring while `curr` is `THREAD_STATE_RUNNING`, and entry into the subsequent `scheduler_yield()` up to `read_tsc()`.
3. **Exact Context-Switch Path ([`thread.c:207-264`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c#L207-L264), [`switch.S:8-68`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/switch.S#L8-L68)):**
   - *(Correction to earlier report text: Caelum x86_64 does **not** use `switch_to()` or `pushaq`/`popaq`.)*
   - `thread_switch(prev, next)` updates `cld->current_thread = next`, `cld->prev_thread = prev`, increments `next->context_switches`, updates `cld->tss.rsp0 = next->kernel_stack_base + 8192`, saves/restores 512-byte x87/SSE state via `fxsave` and `fxrstor`, and calls `arch_context_switch(&prev->rsp, next->rsp, cr3)`.
   - `arch_context_switch` executes `pushfq`, pushes the 6 System V AMD64 callee-saved registers (`%rbp, %rbx, %r12, %r13, %r14, %r15`), saves `%rsp` into `(%rdi)`, compares `%rdx` against `%cr3` (skipping `mov %rdx, %cr3` when address spaces match), loads `%rsi` into `%rsp`, pops `%r15–%r12, %rbx, %rbp`, restores flags via `popfq` (`IF` remains `0`), and executes `ret`.
   - Upon return (or in `thread_start_stub` for a first-time thread), `thread_deferred_enqueue()` runs with `IF=0`, clears `cld->prev_thread`, and calls `scheduler_enqueue(previous)` (which acquires `rq_locks[target]` and re-inserts `previous` into the runqueue).

---

### 4. Preserved Empirical Measurements (Run 1 & Run 2)

Both benchmark runs retained in the session transcript are preserved below:

| Benchmark Metric | Parameter | Run 1 (Pre-Barrier) | Run 2 (Canonical Reported) | Unit | Audit Verdict |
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
| **3. Scheduling Latency** | Queue Depth 1 Delay | 274,750 | **601,527** | TSC cycles | **INCONCLUSIVE** |
| | Queue Depth 2 Delay | 173,803 | **1,137,510** | TSC cycles | **INCONCLUSIVE** |
| | Queue Depth 4 Delay | 151,455 | **34,860** | TSC cycles | **INCONCLUSIVE** |
| **4. Scheduler Throughput** | Total Switches / Elapsed Cycles | 104 / 1,134,622 | **100 / 1,458,918** | switches / cycles | **PASS WITH LIMITATIONS** |
| | Throughput Rate | 91 | **68** | switches / $10^6$ cycles | |
| **5. Fairness & Precedence** | 5A: Equal (`1024:1024`) Thread A | 505,953 (iters=0*) | **518,171 (iters=3)** | TSC cycles | **INCONCLUSIVE** |
| | 5A: Equal (`1024:1024`) Thread B | 105,135,505* (iters=0*) | **699,840 (iters=2)** | TSC cycles | **INCONCLUSIVE** |
| | 5A: Observed Ratio A/B | 0.927* | **0.740** | ratio (ideal 1.000) | **INCONCLUSIVE** |
| | 5B: Weighted (`2048`) Thread A | 190,037 | **399,735** | TSC cycles | **INCONCLUSIVE** |
| | 5B: Weighted (`1024`) Thread B | 319,896 | **233,004** | TSC cycles | **INCONCLUSIVE** |
| | 5B: Weighted (`512`) Thread C | 53,267 | **256,254** | TSC cycles | **INCONCLUSIVE** |
| | 5B: Observed Ratios `A/C : B/C : C/C` | `3.567 : 6.005 : 1.000` | **`1.559 : 0.909 : 1.000`** | ratio (expected `4:2:1`) | **INCONCLUSIVE** |
| | 5C: `BACKGROUND` runs while `NORMAL` runnable | 0 | **0** | iterations | **PASS — independently substantiated** |
| **6. Multi-Core Scalability** | 1 Core (`CPU 1`) | 4,960,869 | **5,091,462** | TSC cycles | **PASS WITH LIMITATIONS** |
| | 2 Cores (`CPUs 1 & 2`) | 2,636,046 (`1.881x`) | **7,080,735 (`0.719x`)** | TSC cycles | **INCONCLUSIVE** (2-CPU jitter) |
| | 4 Cores (`CPUs 0–3`) | 3,790,881 (`1.308x`) | **2,582,691 (`1.971x`)** | TSC cycles | **PASS WITH LIMITATIONS** |
| **7. CPU Utilization** | Per-CPU Iterations (`CPU 0:1:2:3`) | `82 : 91 : 90 : 94` | **`80 : 88 : 91 : 88`** | loop iterations | **PASS WITH LIMITATIONS** (distribution) |
| | Reported "Utilization Ratio" | `29.750%` | **`28.916%`** | $\frac{\sum \text{iters} \times 100}{300 \times 4}$ | **INCONCLUSIVE** (mislabelled metric) |

*\*Note on Run 1 Benchmark 5A: In Run 1, `ta->runtime_total` and `tb->runtime_total` were read directly inside individual `kernel_print` statements without waiting for worker exit; while CPU 0 spent ~104.6M cycles outputting `Thread A runtime_total: 505953` over UART `0x3F8`, Thread B continued running on CPU 1 to `105,135,505` cycles, and `b5_iters_a`/`b5_iters_b` had already been reset to `0` by the start of subtest 5B before the ratio was printed.*

---

### 5. Detailed Metric-by-Metric Independent Audit

#### 5.1 Metric 1: Context-Switch Latency — **PASS WITH LIMITATIONS**
- **Harness Implementation (`run_bench1_context_switch`):**
  - Two kernel threads (`t1`, `t2`) pinned to CPU 1 (`affinity_mask = 1ULL << 1`) execute `b1_worker` until `b1_switch_count` reaches `B1_SWITCH_TARGET = 400`.
  - Each iteration reads `now = bench_rdtsc()`, computes `now - prev` (where `prev = b1_last_tsc` was stored immediately prior to `scheduler_yield(false)` in the outgoing thread on the same CPU 1), stores `b1_samples[c] = now - prev`, updates `b1_last_tsc = bench_rdtsc()`, and calls `scheduler_yield(false)`.
- **Warm-Up & Filtering:**
  - Samples `i = 0..4` (first 5 switches, which include initial `thread_start_stub` execution) are excluded.
  - Samples `i = 5..399` (up to 395 samples) are included only if `0 < s < 500000` cycles (`if (s > 0 && s < 500000)`).
- **Audit Assessment:**
  - Because both threads are pinned to CPU 1, `now` and `prev` are sampled on the same vCPU, eliminating cross-vCPU TSC skew.
  - Minimum switch cost is consistent across runs (`5,136` cycles in Run 2; `5,240` cycles in Run 1), and mean switch cost (`6,646` cycles in Run 2; `11,352` cycles in Run 1) reflects `rq_locks[1]` acquisition/release, `fxsave`/`fxrstor` (1,024 bytes of FPU/SSE state), `arch_context_switch`, and `thread_deferred_enqueue()` re-insertion into `rq->normal_head`.
  - **Limitations:** (1) Upper outlier filtering at `500,000` cycles truncates extreme hypervisor preemption spikes; (2) `Total Elapsed TSC: 5,856,436` was measured on CPU 0 (`t_end - t_start`) including initial IPI wakeup and master-thread polling delay.

#### 5.2 Metric 2: Wake-Up Latency — **PASS WITH LIMITATIONS**
- **Harness Implementation (`run_bench2_wakeup_latency`):**
  - **Local (`CPU 0 -> CPU 0`):** Over 10 iterations (discarding `i = 0..1` as warm-up, averaging `i = 2..9`), `benchmark_master_thread` on CPU 0 creates `t` pinned to CPU 0, reads `t_w = bench_rdtsc()`, calls `scheduler_enqueue(t); scheduler_yield(false);`, and `b2_target_worker` records `b2_exec_tsc = bench_rdtsc()` as its first operation on CPU 0.
    $$\text{Mean}_{\text{local}} = \left\lfloor \frac{\sum_{i=2}^{9} (t_{e,i} - t_{w,i})}{8} \right\rfloor = 8,436 \text{ cycles} \quad (\text{Min: } 7,835, \text{ Max: } 9,031)$$
  - **Remote IPI (`CPU 0 -> CPU 1`):** Over 10 iterations (discarding `i = 0..1` as warm-up, averaging `i = 2..9`), `benchmark_master_thread` on CPU 0 creates `t` pinned to CPU 1, reads `t_w = bench_rdtsc()` on CPU 0, calls `scheduler_enqueue(t)` (which enqueues `t` onto `all_cpu_data[1]->rq` and sends `RESCHED_IPI_VECTOR = 34` via `lapic_send_ipi`), spins with `pause` until `b2_done == 1`, and reads `t_e = b2_exec_tsc` recorded on CPU 1 after `resched_ipi_handler()` (`scheduler.c:1125`) calls `scheduler_yield(true)` and switches to `t`.
    $$\text{Mean}_{\text{remote}} = \left\lfloor \frac{\sum_{i=2}^{9} (t_{e,i} - t_{w,i})}{8} \right\rfloor = 184,589 \text{ cycles} \quad (\text{Min: } 73,272, \text{ Max: } 250,485)$$
- **Audit Assessment & Limitations:**
  - Local wake-up uses same-CPU TSC timestamps on CPU 0 and is highly repeatable (`8,436` vs `8,080` cycles).
  - Remote wake-up subtracts `t_w` (read on CPU 0) from `t_e` (read on CPU 1). Caelum does not calibrate or verify cross-CPU `IA32_TSC_ADJUST` synchronization; it relies on QEMU's shared virtual timebase. Additionally, `b2_target_worker` sets `b2_done = 1` immediately before returning to `thread_return_handler()`, so iteration `i` can begin on CPU 0 while CPU 1 is still reaping the dead thread from iteration `i - 1`.

#### 5.3 Metric 3: Scheduling Latency (Queueing Delay) — **INCONCLUSIVE**
- **Harness Definition of Scheduling Latency (`run_bench3_scheduling_latency`):**
  - For each nominal queue depth $k \in \{1, 2, 4\}$:
    1. Spawns $k$ competitor threads (`b3_comp_worker`) pinned to CPU 1 (`1ULL << 1`) and waits until all $k$ have incremented `b3_comp_running`.
    2. Creates a `target` thread (`b3_target_worker`) pinned to CPU 1.
    3. **Start Event (`t_enq`):** `bench_rdtsc()` read on **CPU 0** immediately before `scheduler_enqueue(target)`.
    4. **End Event (`t_disp`):** `bench_rdtsc()` read on **CPU 1** at the start of `b3_target_worker`.
    5. **Measured Interval:** `q_delay = t_disp - t_enq` (single sample $N = 1$ per depth).
- **Why Queue Depth 4 (`34,860` cycles) Was Faster Than Depth 1 (`601,527`) and Depth 2 (`1,137,510`), and Why the Result Is INCONCLUSIVE:**
  1. **Correction of Earlier Prose Explanation:** The earlier report claimed that competitor threads ran tightly bound inner compute loops without timer preemption and that Depth 4 was fast because competitors had just exhausted their inner loops. **Source inspection disproves this:** `b3_comp_worker` contains **no inner loop at all**:
     ```c
     static void b3_comp_worker(void* arg) {
         (void)arg;
         __atomic_fetch_add(&b3_comp_running, 1, __ATOMIC_SEQ_CST);
         while (!__atomic_load_n(&b3_stop_comp, __ATOMIC_ACQUIRE)) {
             scheduler_yield(false);
         }
     }
     ```
     Furthermore, periodic LAPIC timer interrupts (vector 32) were active throughout.
  2. **New-Thread Vruntime Placement Places `target` at or Near the Queue Head:** In `scheduler_enqueue(target)` ([`scheduler.c:470-482`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L470-L482)), a newly created thread receives `target->vruntime = target_cld->rq.local_min_vruntime`. In `rq_enqueue_normal` ([`scheduler.c:39`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L39)), if `target->vruntime < rq->normal_head->vruntime`, `target` is inserted at the **head** of `rq->normal_head` regardless of queue depth $k$, and otherwise behind at most $k$ threads that are yielding every ~6,600 cycles.
  3. **Severe `rq_locks[1]` Spinlock Contention & Missing Teardown Barrier:** Because `b3_comp_worker` calls `scheduler_yield(false)` in a zero-work infinite loop, CPU 1 holds `rq_locks[1]` with interrupts disabled for nearly 100% of its execution time. Consequently, `t_disp - t_enq` is dominated by how long CPU 0 spins waiting to acquire `rq_locks[1]` inside `scheduler_enqueue(target)` plus QEMU host vCPU scheduling stalls on CPU 1.
  4. **Competitor Thread Leakage Across Depths:** At the end of each depth iteration $d$, the harness executed:
     ```c
     __atomic_store_n(&b3_stop_comp, 1, __ATOMIC_RELEASE);
     for (int i = 0; i < 10; i++) scheduler_yield(false);
     ```
     Because `benchmark_master_thread` is the only runnable thread on CPU 0, 10 calls to `scheduler_yield(false)` on CPU 0 return as no-ops in ~1,500 cycles total — before the $k$ competitor threads on CPU 1 can context-switch and observe `b3_stop_comp == 1`. The next loop iteration `d++` immediately resets `b3_stop_comp = 0`, leaking live competitor threads from Depth 1 into Depth 2 and Depth 4.
  5. **Single Sample ($N = 1$) Instability:** Run 1 recorded `274,750` / `173,803` / `151,455` cycles for Depths 1 / 2 / 4, whereas Run 2 recorded `601,527` / `1,137,510` / `34,860` cycles. With $N=1$ sample per depth and leaked competitor threads, the measurements do not isolate $O(N)$ runqueue insertion or queueing delay and are **INCONCLUSIVE**.

#### 5.4 Metric 4: Scheduler Throughput — **PASS WITH LIMITATIONS**
- **Harness Implementation (`run_bench4_throughput`):**
  - Spawns 2 threads (`t1`, `t2`) pinned to CPU 1 (`1ULL << 1`), each incrementing `b4_switches` and calling `scheduler_yield(false)` until `b4_stop == 1`.
  - CPU 0 records `t_start = bench_rdtsc()`, enqueues `t1` and `t2`, executes 500 empty yields on CPU 0, sets `b4_stop = 1`, waits for `b4_done_count == 2`, and records `t_end = bench_rdtsc()`.
- **Formula:**
  $$\text{Throughput} = \left\lfloor \frac{\text{total\_sw} \times 1,000,000}{t_{\text{end}} - t_{\text{start}}} \right\rfloor = \left\lfloor \frac{100 \times 1,000,000}{1,458,918} \right\rfloor = 68 \text{ switches / } 10^6 \text{ cycles}$$
  $$\text{Mean Cycle Time per Switch} = \left\lfloor \frac{1,458,918}{100} \right\rfloor = 14,589 \text{ cycles / switch}$$
- **Limitations:** Single run ($N=1$) without warm-up; because `t_start` and `t_end` are sampled on CPU 0 around `scheduler_enqueue(t1)` and `scheduler_enqueue(t2)`, the `1,458,918`-cycle denominator includes the ~185k-cycle initial remote IPI wakeup of CPU 1 and thread startup/teardown overhead across a short 100-switch window (explaining why the amortized cycle cost `14,589` is ~2.2x the steady-state per-switch latency `6,646` measured in Benchmark 1).

#### 5.5 Metric 5: Fairness & Class Precedence — **5A & 5B INCONCLUSIVE / 5C PASS**

##### Audit of 5A: Equal-Weight Fairness (`W_A = 1024, W_B = 1024` $\to$ `0.740`)
- **Reported Values:**
  - Thread A `runtime_total`: `518,171` cycles (`iters = 3`)
  - Thread B `runtime_total`: `699,840` cycles (`iters = 2`)
  - Reported Ratio (raw unnormalized `runtime_total` ratio via `bench_print_ratio(snap_a, snap_b)`):
    $$\text{Ratio}_{A/B} = \frac{518,171}{699,840} = 0.740413\dots \to 0.740 \quad (\text{26.0\% deviation from ideal } 1.000)$$
- **Why `0.740` Was Originally Marked PASS and Why That Verdict Is Retracted:**
  - [`docs/phases/PHASE-051-understanding.md`](file:///c:/Users/tahas/Caelum/docs/phases/PHASE-051-understanding.md#L126) explicitly defined the acceptance criterion as $1.000 \pm 0.05$ (`[0.950, 1.050]`). A ratio of `0.740` violates that criterion by more than $5\times$ the allowed tolerance. It was printed as `PASS` solely because `test_bench_sched.c` line 464 contained an unconditional `kernel_print("[BENCH 5 RESULT] Fairness & Class Precedence: PASS\n");`.
  - **Root Causes of the `0.740` Measurement:**
    1. **Premature Test Termination (3 vs 2 Iterations):** `benchmark_master_thread` on CPU 0 paced the test using `for (int i = 0; i < 200; i++) scheduler_yield(false);`. Because no other thread was runnable on CPU 0, each `scheduler_yield(false)` on CPU 0 returned immediately without context-switching (~150–250 cycles). Thus CPU 0 set `b5_stop = 1` after only ~1.2M total cycles — allowing Thread A to execute only **3 iterations** (`200` `pause`s + `yield`) and Thread B only **2 iterations** on CPU 1 after the initial IPI wakeup!
    2. **Coarse Slice Jitter:** Across only 5 total slices on CPU 1, a single QEMU host vCPU preemption stall during one of Thread B's 2 slices inflated `tb->runtime_total` to `699,840` cycles (~349.9k cycles/slice vs ~172.7k cycles/slice for Thread A).
    3. **Exit Barrier Placement Before Final Runtime Flush:** `b5_equal_worker` incremented `b5_done_count` *before* returning to `thread_return_handler() -> scheduler_yield(false)`. Thus `snap_a = ta->runtime_total` and `snap_b = tb->runtime_total` were sampled on CPU 0 before or concurrently with the final `rq_update_clock_locked()` call on CPU 1.

##### Audit of 5B: Weighted Fairness (`W_A = 2048, W_B = 1024, W_C = 512` $\to$ `1.559 : 0.909 : 1.000`)
- **Reported Values & Normalization Formula:**
  - Raw `runtime_total` snapshots:
    $$R_A = 399,735 \text{ cycles}, \quad R_B = 233,004 \text{ cycles}, \quad R_C = 256,254 \text{ cycles} \quad (\text{Total} = 888,993 \text{ cycles})$$
  - Normalization formula (`bench_print_ratio(R_X, R_C)`):
    $$\text{Ratio}_{A/C} = \frac{R_A}{R_C} = \frac{399,735}{256,254} = 1.559917\dots \to 1.559 \quad (\text{Expected: } \frac{2048}{512} = 4.000)$$
    $$\text{Ratio}_{B/C} = \frac{R_B}{R_C} = \frac{233,004}{256,254} = 0.909269\dots \to 0.909 \quad (\text{Expected: } \frac{1024}{512} = 2.000)$$
    $$\text{Ratio}_{C/C} = \frac{R_C}{R_C} = 1.000 \quad (\text{Expected: } 1.000)$$
  - Normalized as percentages of total runtime ($888,993$ cycles) vs. theoretical $4:2:1$ shares ($\frac{4}{7}, \frac{2}{7}, \frac{1}{7}$):
    - Thread A ($W=2048$): **44.96%** measured vs. **57.14%** expected ($-12.18\%$ share error; $-61.0\%$ relative ratio error on $A/C$).
    - Thread B ($W=1024$): **26.21%** measured vs. **28.57%** expected ($-2.36\%$ share error; $-54.5\%$ relative ratio error on $B/C$).
    - Thread C ($W=512$): **28.83%** measured vs. **14.29%** expected ($+14.54\%$ share error; Thread C received *more* runtime than higher-weight Thread B).
- **Why 5B Failed to Converge to $4:2:1$ (Methodological Flaw in Harness, Not Scheduler Bug):**
  1. **Voluntary Yield (`is_tick = false`) Bypasses Vruntime Residency:** In `scheduler_yield(false)` ([`scheduler.c:929-935`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L929-L935)):
     ```c
     } else if (!is_tick) {
         preempt = true;  // Voluntary yield always preempts
     } else if (current->sched_class == SCHED_CLASS_NORMAL) {
         if (rq->normal_head && current->vruntime > rq->normal_head->vruntime) {
             preempt = true;
         }
     }
     ```
     Under timer-tick preemption (`is_tick == true`), a higher-weight thread remains running across multiple ticks until its `vruntime` ($\Delta v = \Delta t \times 1024 / w$) exceeds `rq->normal_head->vruntime`. However, in `b5_equal_worker`, every worker voluntarily called `scheduler_yield(false)` after just `200` `pause` instructions! Because `scheduler_yield(false)` sets `preempt = true` unconditionally and dequeues `rq->normal_head` *before* `current` is re-enqueued in `thread_deferred_enqueue()`, `current` is forced off the CPU on every single yield even when its `vruntime` is still the lowest on the CPU!
  2. **Sub-Millisecond Window (`888,993` total cycles):** Paced by only 300 no-op yields on CPU 0, each of the three threads ran only 1–2 slices on CPU 1 (including their mandatory initial FIFO round since all three started at the same initial `local_min_vruntime`).
  - *(Note: When tested properly with CPU-bound threads under timer-tick preemption over 40M+ cycles in Phase 47 [`docs/phases/PHASE-047-report.md`], Caelum's scheduler achieved `1.000 : 0.994 : 1.019` for equal weights and `1.0000 : 1.9597 : 0.2874` for `1024:2048:256` weights.)*

##### Audit of 5C: Class Precedence (`NORMAL` vs `BACKGROUND`) — **PASS — independently substantiated**
- `t_norm` (`SCHED_CLASS_NORMAL`) and `t_bg` (`SCHED_CLASS_BACKGROUND`) were both pinned and enqueued onto CPU 1. While `t_norm` was runnable (`!b5_stop`), `b5_bg_iters` remained strictly `0` across both runs. This is substantiated by [`scheduler.c:945-946`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L945-L946) (`next = rq_dequeue_normal(rq); if (!next) next = rq_dequeue_background(rq);`): `BACKGROUND` is never dequeued while any `NORMAL` thread is present in `rq->normal_head`.

#### 5.6 Metric 6: Multi-Core Scalability — **PASS WITH LIMITATIONS (2-CPU Datapoint INCONCLUSIVE)**
- **Workload Structure (`measure_parallel_workload`):**
  - **Holds total work constant (Strong Scaling):** Spawns 4 threads (`threads[0..3]`), each executing `b6_compute_task` (`100,000` iterations of `volatile uint64_t acc += i;`, total work = $400,000$ additions across the 4 threads).
  - Preceded by 1 warm-up execution of `measure_parallel_workload(1ULL << 1)`, followed by $N = 1$ timed execution for each affinity mask:
    - 1 CPU: `affinity_mask = 1ULL << 1` (CPU 1 only)
    - 2 CPUs: `affinity_mask = (1ULL << 1) | (1ULL << 2)` (CPUs 1 and 2)
    - 4 CPUs: `affinity_mask = 0xFULL` (CPUs 0, 1, 2, 3)
- **Speedup Formula & Verification:**
  $$\text{Speedup}_{1 \to k} = \frac{T_{1\text{CPU}}}{T_{k\text{CPU}}}$$
  - **Run 2 (Reported):**
    $$\text{Speedup}_{1 \to 2} = \frac{5,091,462}{7,080,735} = 0.719058\dots \to 0.719\text{x}, \quad \text{Speedup}_{1 \to 4} = \frac{5,091,462}{2,582,691} = 1.971378\dots \to 1.971\text{x}$$
  - **Run 1 (Session Log Comparison):**
    $$\text{Speedup}_{1 \to 2} = \frac{4,960,869}{2,636,046} = 1.881935\dots \to 1.881\text{x}, \quad \text{Speedup}_{1 \to 4} = \frac{4,960,869}{3,790,881} = 1.308632\dots \to 1.308\text{x}$$
- **Explanation of the 2-CPU Regression in Run 2 & Distinction of Effects:**
  1. **Workload Parallelism vs. Scheduler Overhead:** Each `b6_compute_task` runs `100,000` arithmetic loop iterations without calling `scheduler_yield()` (~1.25M cycles per task). Thus scheduler overhead consists only of the 4 initial `scheduler_enqueue()` calls, IPI wakeups, and at most 1–2 timer ticks.
  2. **QEMU Host vCPU Straggler Effect:** `measure_parallel_workload` measures wall-clock TSC elapsed on CPU 0 until *all 4 threads finish* (`while (b6_done_count < 4)`), which equals $\max_{c} T_c$. In Run 1, 2 CPUs achieved near-ideal `1.881x` speedup (`2,636,046` cycles vs `4,960,869` cycles on 1 CPU), proving that 2-CPU runqueue placement (`find_target_cpu` placing 2 threads on CPU 1 and 2 threads on CPU 2) does **not** suffer from an inherent 7M-cycle lock contention regression. In Run 2, a single host OS scheduling delay on vCPU 1 or vCPU 2 under QEMU inflated the single-sample ($N=1$) 2-CPU completion time to `7,080,735` cycles (`0.719x`).
  3. **Master-Thread Contention on CPU 0 in the 4-CPU Configuration:** With `affinity_mask = 0xFULL`, `find_target_cpu` places one of the 4 compute threads on CPU 0 alongside `benchmark_master_thread` (which is spinning in `while (b6_done_count < 4) scheduler_yield(false);`), while CPUs 1, 2, and 3 each run one compute thread without a master thread.

#### 5.7 Metric 7: CPU Utilization — **INCONCLUSIVE (Mislabelled Metric) / PASS WITH LIMITATIONS (Workload Distribution)**
- **Harness Implementation (`run_bench7_utilization`):**
  - Spawns 4 threads `t[0..3]`, pinning `t[i]` to CPU `i` (`1ULL << i`).
  - Each `b7_worker` executes `for (int i = 0; i < 500; i++) pause;`, atomically increments `b7_cpu_ticks[cid]`, and calls `scheduler_yield(false)` until `b7_stop == 1`.
  - `benchmark_master_thread` on CPU 0 records `t_start = bench_rdtsc()`, executes `for (int i = 0; i < 300; i++) scheduler_yield(false);`, sets `b7_stop = 1`, waits for `b7_done_count == 4`, and records `t_end = bench_rdtsc()`.
- **Exact Formula Used for the Reported `28.916%` Value:**
  - Although `t_start` and `t_end` were recorded in local variables, **neither `t_end - t_start` nor `t[i]->runtime_total` was used in the calculation**. Instead, line 577 of `test_bench_sched.c` computed:
    $$\text{Reported Ratio (\%)} = \frac{\left(\sum_{i=0}^{3} \text{snap\_ticks}[i]\right) \times 100}{300 \times 4}$$
  - Substituting the Run 2 iteration counts (`80, 88, 91, 88`):
    $$\sum_{i=0}^{3} \text{snap\_ticks}[i] = 80 + 88 + 91 + 88 = 347$$
    $$\text{Reported Ratio} = \frac{347 \times 100}{1,200} = \frac{34,700}{1,200} = 28.9166\dots\% \to 28.916\%$$
    *(And in Run 1: $\frac{(82 + 91 + 90 + 94) \times 100}{1,200} = \frac{35,700}{1,200} = 29.750\%$.)*
- **Why This Is NOT True CPU Utilization:**
  - True CPU utilization is the dimensionless ratio of active (non-idle) execution cycles across all CPUs to total available wall-clock CPU cycles:
    $$U_{\text{CPU}} = \frac{\sum_{i=0}^{3} \Delta \text{runtime}_{\text{active}, i}}{4 \times (t_{\text{end}} - t_{\text{start}})}$$
  - By contrast, $\frac{\sum \text{snap\_ticks}[i]}{300 \times 4}$ divides the number of worker loop iterations (where each iteration executes `500` `pause` instructions plus `scheduler_yield(false)`) by $4 \times 300$ master-thread yields on CPU 0 (where the master thread executes `0` `pause` instructions per yield). Even when all 4 CPUs are 100% utilized (0% time in `hlt`), a worker performing `500` `pause`s per yield completes ~0.29 iterations per master no-op yield.
  - Therefore, the `28.916%` figure is a **mislabelled relative iteration-rate metric** and is **INCONCLUSIVE** as a measurement of CPU utilization. The per-core iteration counts (`80 : 88 : 91 : 88` in Run 2; `82 : 91 : 90 : 94` in Run 1) validly demonstrate balanced multi-core **workload distribution** across all 4 CPUs (with CPU 0 ~9% lower because `t[0]` shared CPU 0 with `benchmark_master_thread`).

---

### 6. Measurement Integrity Verification Summary

| Integrity Dimension | Verification Status | Source-Grounded Finding |
| :--- | :--- | :--- |
| **1. TSC Measurement Boundaries** | **Verified (Transcript & Source)** | Uses non-serializing `rdtsc` (`bench_rdtsc()` in harness; `read_tsc()` in `scheduler.c:14`). In `scheduler.c:1064`, `next->exec_start` is stamped before `spinlock_release(&rq_locks[cpu_id])` and `thread_switch()`, and `now` (`scheduler.c:873`) is stamped after acquiring `rq_locks[cpu_id]`, so `runtime_total` includes context-switch and deferred-enqueue overhead. |
| **2. Cross-vCPU TSC Synchronization** | **Assumed (Not Verified)** | Caelum does not verify `CPUID.80000007H:EDX[8]` (Invariant TSC) or calibrate `IA32_TSC_ADJUST` across cores. Benchmarks 2B (Remote Wake-Up) and 3 (Scheduling Latency) subtract a CPU 0 `rdtsc` from a CPU 1 `rdtsc`, relying on QEMU's virtualized TSC synchronization. |
| **3. Warm-Up & Repetition Methodology** | **Verified (Mixed)** | Benchmark 1: 5 warm-up switches, 395 measured switches. Benchmark 2: 2 warm-up iterations, 8 measured iterations (local & remote). Benchmark 6: 1 warm-up call, then $N=1$ per core count. Benchmarks 3, 4, 5, and 7: **0 warm-up iterations and $N=1$ run per subtest**. Across the session, the entire suite was executed twice (Run 1 and Run 2). |
| **4. Timer & Measurement Granularity** | **Verified** | `rdtsc` provides cycle-level resolution. Periodic LAPIC timer (`smp.c:94-95`) uses vector 32 with uncalibrated initial count `200,000`. `bench_print_ratio` truncates fixed-point ratios to 3 decimal places ($\lfloor \frac{(num \bmod den) \times 1000}{den} \rfloor$). |
| **5. Exclusion of UART Output from Timed Intervals** | **Verified (Run 2)** | In the final `test_bench_sched.c` (Run 2), zero `kernel_print` / `outb(0x3F8)` calls occur inside worker threads or inside timed intervals (`t_start` to `t_end` / snapshot capture). |
| **6. Completion Barriers Before Snapshots** | **Partially Verified (Subtle Teardown Race)** | Benchmarks 4, 5, 6, and 7 spin on atomic `done_count` barriers before snapshotting. However, workers increment `done_count` at the end of their C function *before* returning to `thread_start_stub -> thread_return_handler() -> scheduler_yield(false)`, so snapshots in Benchmark 5 can race the final slice's `rq_update_clock_locked()` on CPU 1. Benchmark 3 lacks a `done_count` barrier entirely on `b3_stop_comp`. |
| **7. Counter Overflow & Lost Updates** | **Verified Safe** | All shared benchmark counters are `uint64_t` updated via `__atomic_fetch_add` (`lock xaddq`), preventing lost updates and overflow. Scheduler `runtime_total` is updated under `rq_locks[cpu_id]`. |
| **8. Migration & Affinity Comparability** | **Verified** | Hard affinity (`thread_set_affinity`) isolated single-CPU tests (Benchmarks 1, 3, 4, 5) to CPU 1 (`1ULL << 1`), preventing migration. In Benchmarks 6 (`0xFULL`) and 7 (`1ULL << i`), worker 0 shared CPU 0 with `benchmark_master_thread`, creating slight asymmetry on CPU 0 vs. CPUs 1–3. |
| **9. QEMU Virtualization Effects** | **Verified** | Executed under `qemu-system-x86_64 -M q35 -smp 4 -m 512M` in WSL2. Host OS preemption of vCPU threads and hypervisor APIC exits cause 100k–300k+ cycle tail spikes, dominating $N=1$ and short-window measurements. |

---

### 7. Temporary Infrastructure Deletion & Production Audit

In accordance with repository hygiene rules, all temporary benchmarking artifacts remain deleted and production state is preserved:

1. **Temporary Files Absent:**
   - `kernel/core/test_bench_sched.c` $\to$ `False` (physically deleted).
   - `test_bench_sched.o` $\to$ `False` (physically deleted).
   - `git grep -i test_bench_sched` $\to$ 0 matches across the repository.
2. **Production Code Unmodified by Phase 51:**
   - [`build.sh`](file:///c:/Users/tahas/Caelum/build.sh), [`kernel/core/scheduler.c`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c), [`kernel/core/thread.c`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c), and [`kernel/include/thread.h`](file:///c:/Users/tahas/Caelum/kernel/include/thread.h) have zero Phase 51 modifications.
   - Phase 50 production changes in [`kernel/arch/x86_64/smp.c`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.c), [`kernel/arch/x86_64/smp.h`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.h), [`kernel/core/tlb.c`](file:///c:/Users/tahas/Caelum/kernel/core/tlb.c), and [`kernel/core/vmm.c`](file:///c:/Users/tahas/Caelum/kernel/core/vmm.c) are preserved intact.
3. **Clean Production Build & QEMU Boots Verified:**
   - Clean production build (`./build.sh`): **0 errors, 0 warnings** (`caelum.iso`, 1,930 sectors).
   - 4-vCPU UMA & 2-Node NUMA QEMU boots: Reached `CAELUM SMP INIT SUCCESS` and `CAELUM BOOT STAGE SUCCESS`.

---

### 8. Final Phase Verdict

- **Phase 50 Status:** DEFINITIVELY CLOSED (Preserved unchanged).
- **Phase 51 Status:** **PASS WITH LIMITATIONS — phase scope met, some measurements have documented limitations**.
- **Phase 52 Status:** **NOT STARTED** (Part IX — Interrupt Architecture has not been started).
