# Phase 40 — Memory Reclamation (Understanding)

## Purpose
The purpose of Phase 40 is to implement memory reclamation mechanisms that handle out-of-memory (OOM) situations gracefully. This includes shrinking caches, attempting page reclaim (where possible), managing memory pressure, and performing OOM kills when the physical memory manager is completely exhausted.

## Exact Scope
According to `PHASES.md`, Phase 40 defines:
- page reclaim
- cache reclaim
- swapping
- memory pressure
- OOM behavior
- memory accounting

Based on the actual Caelum repository state:
1. **Cache Reclaim**: SLAB caches currently hold free slabs (`slabs_free`). We will implement a SLAB cache shrinker that returns these free pages to the PMM when memory pressure occurs.
2. **Memory Pressure**: PMM will define memory pressure states. When `pmm_alloc()` fails, it will invoke a synchronous reclaim path.
3. **OOM Behavior**: If reclaim fails to satisfy an allocation, an OOM killer will select the largest userspace process and terminate it.
4. **Memory Accounting**: Processes must track their allocated anonymous physical frames so the OOM killer can identify the largest memory consumer.
5. **Page Reclaim & Swapping (Deferred)**: Since Caelum does not yet have a block device layer, filesystem, or swap file infrastructure (those are in later phases), we cannot implement swapping to disk or evicting anonymous pages. This functionality is explicitly deferred.

## Architectural Dependencies
- **PMM (`pmm.c`)**: The source of truth for free memory. Modifying it to trigger synchronous reclaim when allocations fail.
- **SLAB (`slab.c`)**: Maintains caches of objects. Modifying it to support a `slab_reclaim()` hook.
- **VMM (`vmm.c` / `vmo.c`)**: Manages physical frame lists for VMOs. Need to account for frame usage.
- **Process Subsystem (`process.c`)**: Must track total memory usage for OOM killer heuristics.

## Relevant Existing Subsystems
- SLAB allocator (currently caches unused pages indefinitely).
- PMM (currently fails allocations instantly upon exhaustion).
- VMM (currently has anonymous VMOs with `num_frames`).
- Process (currently has `process_exit`, which tears down the handle table, but thread termination isn't fully robust yet. The OOM killer will invoke `process_exit()` or similar teardown).

## Invariants Preserved
- **Locking**: SLAB cache reclaim must avoid deadlocking with `cache->lock`.
- **SMP Safety**: OOM killer must synchronize with SMP execution to avoid killing processes currently in critical sections.
- **Allocation Atomicity**: Reclaim must only trigger when it is safe to sleep or when `pmm_alloc` is allowed to block. (For simplicity, our PMM will do direct synchronous reclaim).

## What Phase 40 Explicitly Does NOT Implement
- Swapping to disk (no storage driver).
- Page cache eviction (no VFS or file-backed VMOs).
- Background `kswapd`-style reclaim thread (we rely on direct synchronous reclaim for simplicity in this phase).

## Risks and Adversarial Cases
- **Deadlock**: Calling `slab_reclaim()` from `pmm_alloc()` while the caller already holds a SLAB lock.
- **OOM Panic**: Reclaiming memory fails and the kernel needs memory (kernel OOM). We must panic gracefully rather than corrupting memory.
- **Concurrent OOM**: Multiple CPUs hitting OOM simultaneously might try to kill the same process or corrupt the process list.
