# Phase 49 Report: NUMA Scheduling

**Status:** COMPLETE & VERIFIED  
**Phase Scope:** Phase 49 — NUMA Scheduling ([PHASES.md](file:///c:/Users/tahas/Caelum/Phases.md#L881-L889))  

---

## 1. Exact Phase 49 Scope

From [Phases.md](file:///c:/Users/tahas/Caelum/Phases.md#L881-L889):

```text
# PHASE 49 — NUMA Scheduling

Integrate:

- CPU locality
- memory locality
- migration
- balancing
```

Phase 49 strictly implements NUMA-aware CPU locality, physical memory range locality binding, cross-node thread migration, and distance-ordered load balancing / work stealing on top of the Phase 34 NUMA topology foundation ([ADR-0011](file:///c:/Users/tahas/Caelum/adr/ADR-0011-numa-strategy.md)) and Phase 48 SMP scheduler. It does **not** implement Phase 50 (Real-Time Model) or Phase 51 (Scheduler Benchmarking).

---

## 2. Phase 34 NUMA Architecture Integration

Phase 34 ([kernel/include/numa.h](file:///c:/Users/tahas/Caelum/kernel/include/numa.h), [kernel/core/numa.c](file:///c:/Users/tahas/Caelum/kernel/core/numa.c)) established `MAX_NUMA_NODES = 16`, `numa_node_t`, and UMA fallback initialization (`numa_init()`). Phase 49 extends this architecture with authoritative firmware table registration and topology queries:

- **Proximity Domain Normalization:** [`srat_find_or_alloc_node`](file:///c:/Users/tahas/Caelum/kernel/core/numa.c#L35-L53) normalizes arbitrary 32-bit ACPI proximity domains (`pxm`) into contiguous internal Caelum node IDs (`0 <= node_id < active_nodes <= MAX_NUMA_NODES`).
- **Staged SRAT Commit & UMA Fallback:** [`numa_srat_begin`](file:///c:/Users/tahas/Caelum/kernel/core/numa.c#L60-L81) and [`numa_srat_commit`](file:///c:/Users/tahas/Caelum/kernel/core/numa.c#L132-L169) stage discovered affinity entries and only replace the single-node UMA default (`active_nodes = 1`, Node 0 covering all RAM and CPUs) if $\ge 1$ valid node and $\ge 1$ valid CPU or memory affinity record were parsed.
- **ACPI SRAT Parsing:** [`parse_srat`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/acpi.c#L118-L176) parses Type 0 Processor Local APIC Affinity, Type 1 Memory Affinity, and Type 2 Processor Local x2APIC Affinity structures with entry-length and table-bound validation.
- **ACPI SLIT Parsing & Distance Matrix:** [`parse_slit`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/acpi.c#L178-L209) is invoked after `parse_srat` commits, populating `numa_distances[src][dst]` via [`numa_set_distance_by_pxm`](file:///c:/Users/tahas/Caelum/kernel/core/numa.c#L171-L182) and queried via [`numa_get_distance`](file:///c:/Users/tahas/Caelum/kernel/core/numa.c#L233-L238) (`10` local, `20` remote fallback when SLIT is absent or out-of-range).

---

## 3. CPU-to-Node Mapping & Memory Locality Model

- **CPU-to-Node Mapping:** During [`smp_init`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.c#L204-L286), both the BSP and each AP resolve `cld->numa_node_id = numa_get_node_for_lapic(cpu->lapic_id)` from the SRAT APIC mapping table and register their logical `cpu_id` (`0 .. cpu_count - 1`) via [`numa_register_cpu`](file:///c:/Users/tahas/Caelum/kernel/core/numa.c#L184-L196).
- **Honest Memory Locality Representation:**
  - Physical memory ranges from SRAT Type 1 entries are stored in `mem_ranges[]` and `nodes[].start_addr/length` in [kernel/core/numa.c](file:///c:/Users/tahas/Caelum/kernel/core/numa.c), queried via [`numa_node_for_phys_addr`](file:///c:/Users/tahas/Caelum/kernel/core/numa.c#L214-L231).
  - Each `thread_t` ([kernel/include/thread.h](file:///c:/Users/tahas/Caelum/kernel/include/thread.h#L55)) carries `uint32_t preferred_node`, initialized in [`thread_create`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c#L107-L115) from `smp_get_current_node()` and configurable via [`thread_set_preferred_node`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c#L335-L341) or bound to a physical memory address via [`thread_bind_memory_locality`](file:///c:/Users/tahas/Caelum/kernel/core/thread.c#L350-L355).
  - The Physical Memory Manager ([`pmm_alloc_node`](file:///c:/Users/tahas/Caelum/kernel/core/pmm.c#L172-L176)) remains a global bitmap allocator wrapper around `pmm_alloc()`, and `vmo_t` does not track per-page NUMA ownership. No fake per-page VMO/PMM locality is claimed.

---

## 4. NUMA Placement, Balancing, Work Stealing, and Hysteresis

- **Effective Load Metric:** [`cpu_effective_load`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L221-L229) computes `rq.normal_count + rq.bg_count + (current_thread running and != exclude_thread ? 1 : 0)`. `struct run_queue` ([kernel/arch/x86_64/smp.h](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/smp.h#L27-L36)) tracks `uint32_t bg_count` in the existing 4-byte alignment padding after `normal_count`, preserving `sizeof(struct run_queue) == 48` and all `struct cpu_local_data` assembly offsets (`0, 8, 16, 24, 32, 40, 176`).
- **Initial Placement & Rebalancing (`find_target_cpu` / `scheduler_select_target_cpu`):**
  1. Hard CPU affinity (`thread->cpu_affinity`) is strictly enforced first; a CPU disallowed by `cpu_affinity` is never selected even if it resides on `preferred_node`.
  2. When a thread is explicitly targeted to another CPU via [`scheduler_migrate_thread`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L449-L586) (`assigned != local_id`), `find_target_cpu` honors `assigned`.
  3. Among affinity-allowed CPUs on `preferred_node`, `find_target_cpu` selects `best_pref_cpu` with minimum `cpu_effective_load(cld, thread)`.
  4. **Same-Node Balancing before Cross-Node Spillover:** If `assigned` on `preferred_node` has competing work (`assigned_load >= 1`) while a sibling CPU on `preferred_node` is idle (`best_pref_load == 0`), the thread moves to the idle sibling on the same node.
  5. **Cross-Node Spillover:** Only when all affinity-allowed CPUs on `preferred_node` are saturated (`best_pref_load >= 1`) and a remote node has an idle CPU (`best_rem_load == 0`, ordered by minimum SLIT distance `numa_get_distance(pref_node, cnode)`) does placement spill over to `best_rem_cpu`.
  6. **Anti-Thrashing Hysteresis:** Once a thread is running on a remote node (`assigned_node != pref_node`) with `assigned_load == 0`, it remains on `assigned` while `preferred_node` is full (`best_pref_load >= 1`) and only returns to `preferred_node` when an idle CPU opens on `preferred_node` (`best_pref_load == 0`).
- **NUMA Distance-Ordered Work Stealing (`try_steal_work`):**
  - Invoked from both [`timer_interrupt_handler`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L868-L890) and [`resched_ipi_handler`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L896-L914) when `cld->rq.normal_count == 0` and the CPU is idle or running `SCHED_CLASS_BACKGROUND`.
  - Candidate donors are ordered by minimum `numa_get_distance(local_node, remote_node)` first (preferring same-node donors at distance `10` over remote-node donors at distance `20`), then by highest active normal thread count.
  - Cross-node stealing is suppressed if the donor node (or candidate thread's `preferred_node`) still has an idle sibling CPU (`node_has_idle_cpu`), guaranteeing same-node balancing before cross-node stealing.
  - If `local_cpu` is completely idle and no `SCHED_CLASS_NORMAL` thread is stealable, Pass 2 steals a starved `SCHED_CLASS_BACKGROUND` thread from a busy donor (`cpu_effective_load >= 2`), ordered by SLIT distance.

---

## 5. Vruntime Normalization & Running-Thread Cross-Node Migration

- **Cross-Node Vruntime Formula:** [`normalize_migrated_vruntime`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L152-L189) flushes destination in-flight execution (`rq_update_clock_locked`), synchronizes an idle destination's `local_min_vruntime` up to `src_min`, computes signed scheduling debt $\Delta_T = \text{int64\_t}(v_T - \text{src\_min})$, re-anchors to $\text{dst\_min} + \Delta_T$, and clamps negative credit to $\text{latency\_bonus}(w_T) = \lfloor (2{,}000{,}000 \times 1024) / w_T \rfloor$. Positive debt ($\Delta_T > 0$) is preserved identically across nodes.
- **Running-Thread Cross-Node Migration:** When the sole running thread on CPU $A$ (Node $N_A$) must migrate to CPU $B$ (Node $N_B$), [`scheduler_yield`](file:///c:/Users/tahas/Caelum/kernel/core/scheduler.c#L733-L767) sets `cld->current_thread = NULL`, `cld->prev_thread = current`, saves FPU state via `fxsave`, switches to `cld->graveyard_stack_top` via [`thread_idle_and_enqueue`](file:///c:/Users/tahas/Caelum/kernel/arch/x86_64/switch.S#L78-L108) before calling `thread_deferred_enqueue()` -> `scheduler_enqueue()`, and when later resumed on CPU $B$ calls `thread_deferred_enqueue()` on CPU $B$ before restoring interrupts so CPU $B$'s outgoing `prev_thread` is never stranded.

---

## 6. Verification Summary

1. **Temporary Development & Adversarial Multi-Node Test Campaign (16/16 PASS):**
   - Executed on 2-node, 4-CPU QEMU (`Node 0: CPUs 0-1, RAM [0, 256MB); Node 1: CPUs 2-3, RAM [256MB, 512MB); SLIT distance 10 local / 20 remote`) and `-smp 1` UMA fallback.
   - Verified SRAT/SLIT discovery, local placement & memory range binding (`40/40` on Node 0 and `40/40` on Node 1), same-node balancing (`120/120` on Node 0 across CPUs 0 and 1, `0` on Node 1), cross-node spillover, remote work stealing (`0` duplicate executions), hard affinity overriding `preferred_node` (`40/40` on Node 1), dynamic running-thread cross-node affinity migration, `NORMAL` vs `BACKGROUND` cross-node scheduling, 2:1 weighted fairness on Node 1 (`ratio_x100 = 0xC8 = 2.00x`), 40-hop cross-node migration anti-gaming (`mig_share_pct = 0x32 = 50%`), cross-node `XMM3` FPU preservation (`0` corruptions), same-process 4-thread cross-node `CR3` and stack isolation, different-process cross-node `CR3`/`TSS.RSP0` and Ring-3 `SYS_YIELD`/`SYS_EXIT` syscalls, `RESCHED_IPI_VECTOR` idle remote node wakeup, 12-thread cross-node exit/reaping (`refcount == 1 -> 0`), and malformed/out-of-range query resilience.
2. **Temporary Test Cleanup & Sequential Production Verification:**
   - Physically deleted `kernel/core/test_p49.c` and `test_p49.o` and restored `kernel/arch/x86_64/smp.c` and `build.sh`.
   - Executed clean production build (`./build.sh`), foreground UMA production QEMU verification (`-smp 4`), and foreground multi-node NUMA production QEMU verification (`FOUND SRAT`, `SRAT NODES DISCOVERED: 0x0000000000000002`, `FOUND SLIT`, `CAELUM ACPI INIT SUCCESS`, `CAELUM SMP INIT SUCCESS`, `CAELUM BOOT STAGE SUCCESS`).
