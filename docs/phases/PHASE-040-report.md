# Phase 40 Report — Memory Reclamation

## 1. Overview of Work Completed

Phase 40 defined the core memory reclamation and out-of-memory (OOM) handling semantics for the Caelum kernel. Given the lack of a storage and block subsystem at this stage in `PHASES.md` (meaning swap and file-backed eviction are explicitly deferred), this phase focused strictly on handling physical memory exhaustion robustly through cache shrinking and OOM killing.

We accomplished the following:
1.  **Phase Understanding & ADR Generation**:
    *   Authored `docs/phases/PHASE-040-understanding.md` outlining the exact scope of reclaim available before block devices.
    *   Authored `adr/ADR-0040-memory-reclamation.md` establishing the architectural choice of *Direct Synchronous Reclaim*, bypassing the need for an asynchronous `kswapd` thread.

2.  **SLAB Cache Shrinking**:
    *   Implemented `spinlock_try_acquire` in `sync/spinlock.h` to allow for lock polling during cache reclamation, averting deep deadlocks when the allocator holds locks.
    *   Implemented `slab_reclaim()` in `slab.c`, which iterates through all SLAB caches and forcefully reclaims completely empty cache slabs (`slabs_free`), returning them sequentially back to the Physical Memory Manager (PMM).

3.  **Resident Set Size (RSS) Memory Accounting**:
    *   Added `rss_frames` tracking inside the `vm_space_t` abstraction (`include/vmm.h`).
    *   Instrumented `paging_map` and `paging_unmap` hooks inside `vmm.c` (across `vmm_map`, `vmm_unmap`, `vmm_protect`, and the Page Fault Handler) to atomically increment and decrement the mapped physical frame count of the owning address space.

4.  **Direct Synchronous Reclaim and OOM Killer**:
    *   Modified `pmm_alloc` in `pmm.c` to handle the `-1` exhaustion state dynamically. Instead of failing immediately, the PMM now:
        1. Temporarily drops the PMM lock.
        2. Executes `slab_reclaim()` across all caches.
        3. If memory is recovered, transparently recursively restarts the allocation.
        4. If `slab_reclaim()` recovers nothing, triggers `process_oom_kill_largest()`.
    *   Implemented the OOM Killer in `process.c`. It locks the process table, evaluates the RSS of all non-dead processes, selects the heaviest memory consumer, and immediately schedules it for destruction via `process_exit`.
    *   Fixed a critical memory leak in `process_exit` where `vmm_destroy_space(proc->space)` was omitted, meaning a killed process would previously fail to yield its physical pages. This ensures the OOM Killer synchronously recovers physical frames.

## 2. Adversarial Audits and Safety Proofs

*   **Reclaim Deadlock Prevention**: A catastrophic deadlock condition was mitigated. If a thread called `kmem_cache_alloc()`, held a SLAB `cache->lock`, and subsequently triggered a `pmm_alloc()` exhaustion, calling `slab_reclaim()` would result in the thread waiting on its own lock. `slab_reclaim()` now uses `spinlock_try_acquire()`, deliberately bypassing locked caches to avert deadlocks.
*   **OOM Asynchrony**: Tearing down a process takes time. However, `vmm_destroy_space` proactively calls `paging_unmap` on all mapped areas, freeing frames back to the PMM synchronously during `process_exit()`. Thus, when `pmm_alloc()` resumes its search loop after the killer runs, physical pages are guaranteed to be in the bitmap.
*   **Missing Storage Abstractions**: Code paths requiring swap (`kswapd`, anonymous page eviction) are strictly deferred.

## 3. Current Status
Phase 40 is completely fulfilled and integrated into the repository. The OS cleanly survives the build phase and boots to the `SUCCESS` checkpoint in QEMU.

**Phase 40 is COMPLETE.**
