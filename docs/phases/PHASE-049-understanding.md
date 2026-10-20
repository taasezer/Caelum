# Phase 49 Understanding: NUMA Scheduling

## 1. Exact Phase 49 Wording from `Phases.md`

From `Phases.md` (lines 881–889):
```text
# PHASE 49 — NUMA Scheduling

Integrate:

- CPU locality
- memory locality
- migration
- balancing
```

Adjacent phase boundaries in `Phases.md`:
- **Phase 48 (COMPLETED):** SMP Scheduling (per-CPU run queues, CPU affinity, migration, load balancing, work stealing).
- **Phase 49 (CURRENT):** NUMA Scheduling (CPU locality, memory locality, migration, balancing).
- **Phase 50 (DEFERRED):** Real-Time Model (soft real-time, hard real-time, deadline scheduling).
- **Phase 51 (DEFERRED):** Scheduler Benchmarking (context-switch latency, wake-up latency, scheduling latency).

---

## 2. Pre-Phase 49 Repository Baseline & Inherited Architecture

### 2.1 Phase 34 NUMA Architecture (`ADR-0011`, `kernel/include/numa.h`, `kernel/core/numa.c`)
- **Defined Structures (`kernel/include/numa.h`):**
  - `MAX_NUMA_NODES` is `16`.
  - `numa_node_t` contains:
    ```c
    typedef struct numa_node {
        uint32_t node_id;
        uint64_t start_addr;
        uint64_t length;
        uint32_t cpu_count;
    } numa_node_t;
    ```
  - Public API prior to Phase 49: `void numa_init(void);` and `numa_node_t* numa_get_node(uint32_t node_id);`.
- **Actual Pre-Phase 49 Implementation (`kernel/core/numa.c`):**
  - `numa_init()` is called in `boot.S` before `pmm_init()` and `acpi_init()`.
  - It initializes only a single UMA fallback node (`nodes[0]`) with `node_id = 0`, `start_addr = 0`, `length = 0xFFFFFFFFFFFFFFFFULL`, `cpu_count = 0`, and sets `active_nodes = 1`.
- **Actual CPU-to-NUMA-Node Mapping (`kernel/arch/x86_64/smp.h`, `kernel/arch/x86_64/smp.c`):**
  - `struct cpu_local_data` contains `uint32_t numa_node_id;` at byte offset `48` (`%gs:48`).
  - In `smp_init()`, both the BSP (`smp.c:208`) and every AP (`smp.c:279`) hardcode `cld->numa_node_id = 0; // Phase 34: UMA / Node 0 fallback`.
  - `smp_get_current_node()` reads `MSR_GS_BASE` (`0xC0000101`), returns `0` if `gs_base == 0`, and otherwise returns `cld->numa_node_id`.
- **Whether ACPI SRAT is Parsed (`kernel/arch/x86_64/acpi.c`):**
  - `acpi_init()` scans the XSDT/RSDT and detects the `"SRAT"` table signature (`acpi.c:199-200`, printing `"FOUND SRAT\n"`), but **does not parse** SRAT subtables (Processor Local APIC/SAPIC Affinity type 0, Memory Affinity type 1, or x2APIC Affinity type 2).
- **Whether ACPI SLIT is Parsed (`kernel/arch/x86_64/acpi.c`):**
  - `acpi_init()` **does not detect or parse** the `"SLIT"` (System Locality Information Table) signature prior to Phase 49.
- **Whether NUMA Distances Currently Exist:**
  - No inter-node distance matrix or distance query helper exists in `numa.h` or `numa.c` prior to Phase 49.
- **Whether Memory Ranges Have NUMA Ownership Metadata:**
  - `numa_node_t` has `start_addr` and `length` fields intended for physical address range ownership, but prior to Phase 49 only `nodes[0]` is populated (`0 .. 0xFFFFFFFFFFFFFFFFULL`) because SRAT Memory Affinity records are not parsed.
- **Whether PMM is NUMA-Aware or Global (`kernel/core/pmm.c`):**
  - The Physical Memory Manager uses a **single global bitmap** (`pmm_bitmap`) protected by a single global spinlock (`pmm_lock`).
  - `pmm_alloc_node(uint32_t node_id)` (`pmm.c:191-198`) is a stub that ignores `node_id` and delegates directly to global `pmm_alloc()`.
  - `slab.c` (`kmem_cache_alloc`, `slab.c:155-156`) calls `pmm_alloc_node(smp_get_current_node())`, which therefore allocates from the global PMM bitmap.
- **Whether VM/VMO Pages Have NUMA Ownership Metadata (`kernel/core/vmm.c`, `kernel/include/vmm.h`):**
  - Neither `vm_space_t`, `vma_t`, nor `vmo_t` stores NUMA node policy or per-page node IDs. Anonymous VMO frames (`vmo->frames[i]`) and page-fault demand-paged frames (`page_fault_handler` in `vmm.c:530`) are allocated globally via `pmm_alloc()`. Only physical addresses themselves can be mapped back to an SRAT memory range if SRAT memory ranges are populated.

---

### 2.2 Phase 45 Scheduling Contract (`ADR-0018`)
- `thread_t` is the sole schedulable entity (`CREATED`, `RUNNABLE`, `RUNNING`, `BLOCKED`, `DEAD`).
- **Single-Run Invariant:** A thread must never be `RUNNING` on more than one CPU simultaneously.
- **Context Atomicity:** Outgoing context (callee-saved GPRs, `RFLAGS`, FPU/SIMD state via `fxsave`, `RSP`) must be completely saved and its kernel stack vacated before another CPU can resume the thread.
- **No Indefinite Starvation:** Every runnable `SCHED_CLASS_NORMAL` thread must eventually receive CPU execution time. NUMA locality is a preference, never a hard constraint that overrides fairness or causes starvation.

### 2.3 Phase 46 Preemption Model
- Periodic LAPIC timer interrupts on vector `32` (`isr32` -> `timer_interrupt_handler`) and voluntary yields (`SYS_YIELD` / `scheduler_yield(false)`) enter `scheduler_yield(bool is_tick)`.
- Outgoing runnable or dead threads are stored in `cld->prev_thread` and processed only after stack switch via `thread_deferred_enqueue()`.
- Per-CPU 4096-byte graveyard stack (`cld->graveyard_stack_top`, allocated via `pmm_alloc()`) is used when a CPU must leave the outgoing thread's stack without a `next` thread (`thread_reap_and_halt` for `DEAD` threads, `thread_idle_and_enqueue` for migrating `RUNNING` threads).

### 2.4 Phase 47 Scheduling Classes & Weighted Fairness
- Two scheduling classes: `SCHED_CLASS_NORMAL` (weight-proportional virtual runtime) and `SCHED_CLASS_BACKGROUND` (FIFO scavenger when no `NORMAL` thread is runnable).
- Virtual runtime progression for `SCHED_CLASS_NORMAL`:
  $$\Delta v = \max\left(\left\lfloor\frac{\Delta t \times 1024}{w}\right\rfloor, 1\right), \quad w \in [1, 65536]$$
- Waking/migrating credit is bounded by the one-tick latency bonus floor:
  $$\text{latency\_bonus} = \left\lfloor\frac{2{,}000{,}000 \times 1024}{w}\right\rfloor, \quad \text{floor\_vruntime} = \max(\text{local\_min\_vruntime} - \text{latency\_bonus}, 0)$$

### 2.5 Phase 48 SMP Scheduling Architecture (`kernel/core/scheduler.c`, `kernel/core/thread.c`)
- **Per-CPU Runqueues (`struct run_queue` at offset `64` in `struct cpu_local_data`):**
  - Protected by `rq_locks[cpu_id]` (`spinlock_t`).
  - Contains `normal_head` (sorted ascending by `vruntime`), `normal_count`, `normal_weight_sum`, `bg_head`, `bg_tail`, and `local_min_vruntime`.
- **CPU Affinity Model:**
  - `thread->cpu_affinity` (64-bit bitmask, default `~0ULL`), validated against online `scheduler_ready` CPUs in `thread_set_affinity()`.
- **Current Load Metric & Placement (`find_target_cpu`):**
  - Checks if `thread->assigned_cpu` is valid, allowed by `cpu_affinity`, and completely idle (`!current_thread && normal_count == 0`).
  - Otherwise scans all online `scheduler_ready` CPUs allowed by `cpu_affinity`, returning the first completely idle CPU or the CPU with minimum `rq.normal_count`.
  - Currently completely unaware of `cld->numa_node_id` or NUMA topology.
- **Migration Model (`scheduler_migrate_thread`):**
  - Acquires `rq_locks[min(src, dst)]` then `rq_locks[max(src, dst)]` with `IF=0`.
  - If `RUNNING` on `src_cpu`, sets `thread->assigned_cpu = target_cpu` and `src_cld->needs_resched = 1`, then yields locally or sends `RESCHED_IPI_VECTOR` (`34`).
  - If `RUNNABLE` on `src_cpu`, unlinks from `src_cld->rq`, flushes source clock, normalizes `vruntime` via `normalize_migrated_vruntime()`, enqueues on `dst_cld->rq`, and sends a coalesced `RESCHED_IPI_VECTOR` (`34`).
- **Work Stealing (`try_steal_work`):**
  - Invoked from `timer_interrupt_handler()` when `!cld->current_thread && cld->rq.normal_count == 0`.
  - Scans all online CPUs uniformly without NUMA node preference for `rq.normal_count >= 2`, steals the tail-most affinity-eligible `SCHED_CLASS_NORMAL` thread, normalizes its `vruntime`, and enqueues it locally.
  - Note: Currently `try_steal_work` only inspects `normal_count` / `normal_head` and does not steal `SCHED_CLASS_BACKGROUND` work when an idle CPU has no local work and another CPU has queued background threads.
- **Reschedule IPI (`RESCHED_IPI_VECTOR = 34`):**
  - Coalesced via `__atomic_exchange_n(&target_cld->needs_resched, 1, __ATOMIC_ACQ_REL) == 0`; cleared under `rq_locks[cpu_id]` at the start of `scheduler_yield()`.
- **Current `vruntime` Normalization (`normalize_migrated_vruntime`):**
  - Preserves signed relative debt $\delta = \text{int64\_t}(T.\text{vruntime} - S.\text{local\_min\_vruntime})$ onto $D.\text{local\_min\_vruntime}$ and clamps credit to `floor_vruntime`.

---

## 3. Functionality Phase 49 Must Implement

1. **Authoritative Firmware NUMA Topology Discovery (`acpi.c`, `numa.c`, `numa.h`, `smp.c`):**
   - Parse ACPI **SRAT** (Processor Local APIC/SAPIC Affinity type 0, Memory Affinity type 1, Processor Local x2APIC Affinity type 2) and **SLIT** (System Locality Information Table) during boot.
   - Normalize arbitrary firmware proximity domains (`pxm`) into contiguous Caelum NUMA node IDs (`0 <= node_id < active_nodes <= MAX_NUMA_NODES`).
   - Record per-node physical memory ranges (`start_addr`, `length`), LAPIC ID $\to$ `node_id` mappings, and the inter-node distance matrix (`numa_get_distance(src_node, dst_node)`, defaulting to `10` for same-node and `20` for remote-node when SLIT is absent).
   - Provide `numa_node_for_phys_addr(uint64_t phys_addr)` to resolve which NUMA node owns a given physical address according to SRAT memory ranges (with fallback to Node `0` on UMA or unmapped ranges).
   - Populate `cld->numa_node_id` for BSP and APs in `smp_init()` from the SRAT LAPIC-to-node mapping and track per-node online CPU counts/masks.
   - Retain a clean, safe **UMA fallback** (`active_nodes = 1`, Node `0`, distance `10`) when SRAT is absent, empty, or malformed.
2. **Truthful CPU & Memory Locality Integration (`thread.h`, `thread.c`, `scheduler.c`):**
   - Because `pmm_alloc()` is global in Caelum, general anonymous VMO pages do not carry per-page NUMA metadata. However, physical addresses within SRAT memory ranges (such as a thread's kernel stack `kernel_stack_base` or process page table root `owner->pml4_phys`) and the creating CPU's node (`smp_get_current_node()`) have well-defined node ownership.
   - Each `thread_t` will carry `uint32_t preferred_node`:
     - Initialized in `thread_create()` from the creating CPU's online NUMA node (`smp_get_current_node()`), or if created before SMP init, from the node owning the thread's kernel stack / process PML4 physical address (`numa_node_for_phys_addr`), defaulting to `0`.
     - Exposed via kernel-internal helpers (`thread_set_preferred_node`, `thread_get_preferred_node`) so kernel subsystems can also bind or query a thread's preferred NUMA node (or set it from a physical memory address via `numa_node_for_phys_addr`).
3. **NUMA-Aware Initial Placement, Same-Node Balancing, and Cross-Node Spillover (`find_target_cpu`):**
   - **Precedence Order:**
     1. Hard correctness & online readiness (`cld->scheduler_ready`, thread state).
     2. Hard CPU affinity constraint (`thread->cpu_affinity`).
     3. Cache-warm assigned CPU (`thread->assigned_cpu`) if online, affinity-eligible, on `preferred_node`, and idle.
     4. **Preferred NUMA node placement & same-node balancing:** Select the least-loaded affinity-eligible CPU on `thread->preferred_node` (preferring a completely idle CPU on `preferred_node`, otherwise the CPU on `preferred_node` with minimal runnable load `rq_load = normal_count + (current_thread ? 1 : 0)`), provided `preferred_node`'s best CPU is not overloaded relative to a remote idle/lightly-loaded CPU beyond the cross-node spillover threshold.
     5. **Distance-aware cross-node spillover fallback:** If `preferred_node` has no affinity-eligible online CPUs, or if all eligible CPUs on `preferred_node` are busy (`best_pref_load >= 2`) while another node has an idle or significantly lighter affinity-eligible CPU, spill over to the nearest eligible remote node (ordered by `numa_get_distance(preferred_node, candidate_node)`, then lowest CPU load).
4. **NUMA-Aware Work Stealing (`try_steal_work`) Including `SCHED_CLASS_BACKGROUND`:**
   - When an online CPU is idle:
     1. **Pass 1 (Same-Node Steal):** Prefer stealing from the busiest overloaded CPU (`normal_count >= 2`, or total runnable threads $\ge 2$) in the **same NUMA node** (`distance == 10`).
     2. **Pass 2 (Remote-Node Distance-Ordered Steal):** If no same-node donor has stealable affinity-eligible work, scan remote CPUs ordered by ascending NUMA distance `numa_get_distance(local_node, remote_node)` and descending load.
     3. **Candidate Selection & Class Coverage:** Prefer stealing the highest-`vruntime` (tail) affinity-eligible `SCHED_CLASS_NORMAL` thread when `src->rq.normal_count >= 2` (or `>= 1` if `src->current_thread != NULL`). If no stealable `NORMAL` thread exists and the local CPU has no work at all (`!dst->current_thread && dst->rq.normal_count == 0 && !dst->rq.bg_head`), allow stealing an affinity-eligible `SCHED_CLASS_BACKGROUND` thread when the donor CPU is busy (`(src->current_thread ? 1 : 0) + src->rq.normal_count + bg_count >= 2`), preventing eligible `BACKGROUND` threads from being stranded on a busy remote CPU/node while eligible CPUs idle.
     4. **Migration Hysteresis / Anti-Thrashing:** When a thread is stolen or spilled across nodes cleanly because of load imbalance, preserve its `preferred_node` (home node) while updating `assigned_cpu = local_cpu`, and require a meaningful load delta ($\ge 2$ runnable/running tasks on donor vs. $0$ on receiver) before crossing NUMA nodes so transient 1-task fluctuations never cause cross-node ping-pong thrashing.

---

## 4. Functionality Deliberately Deferred Beyond Phase 49

- **Per-Node PMM Bitmap Partitioning & Page Migration:** Deferred; `pmm.c` remains a single global bitmap allocator and VMO pages are not automatically migrated across nodes on page faults.
- **User-Space NUMA Syscall ABI (`mbind`, `set_mempolicy`, etc.):** Out of scope for Phase 49.
- **Phase 50 Real-Time Scheduling:** No `SCHED_CLASS_RT`, FIFO/RR/EDF, or admission control is implemented in Phase 49.
- **Phase 51 Scheduler Benchmarking:** Quantitative latency/throughput benchmarking suites are deferred to Phase 51.
