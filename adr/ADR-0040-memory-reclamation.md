# ADR-0040: Synchronous Memory Reclamation and OOM Killing

## Problem
In Phase 40, the system must handle memory pressure and out-of-memory (OOM) conditions. Currently, the Physical Memory Manager (`pmm_alloc`) simply returns `NULL` when exhausted, cascading failures upwards and potentially crashing the system. Without swapping or page eviction (which are deferred due to lack of a storage subsystem), the only ways to recover memory are to shrink kernel caches (SLAB) and to terminate memory-heavy processes (OOM Killing).

## Constraints
1. No background thread infrastructure for a `kswapd`-style asynchronous reclaimer is fully robust yet (threads exist but blocking/wakeup primitives are minimal).
2. No filesystem or block device exists, precluding swapping to disk.
3. SLAB allocators can only reclaim fully empty slabs (`slabs_free`).
4. Reclaim logic must avoid deadlocks. If a thread holds a SLAB cache lock and calls `pmm_alloc`, synchronous reclaim must not re-acquire that same cache lock.

## Chosen Architecture: Direct Synchronous Reclaim
We will implement Direct Synchronous Reclaim within `pmm_alloc`.

1. **Reclaim Hooks**: Subsystems (like SLAB) register reclaim callbacks (or we hardcode a call to `slab_reclaim()` in the PMM for simplicity).
2. **Reclaim Execution**: When `pmm_alloc` fails to find a free page, it calls `pmm_reclaim()`. `pmm_reclaim` will ask the SLAB allocator to free all completely empty slabs (`slabs_free`).
3. **OOM Killer**: If `pmm_reclaim` fails to free any pages, `pmm_alloc` invokes the OOM Killer.
4. **Memory Accounting**: `process_t` will include an atomic `memory_allocated_bytes` counter. VMM operations that allocate physical frames for anonymous VMOs will increment the owning process's counter.
5. **OOM Selection**: The OOM Killer will iterate the process table, select the userspace process with the highest `memory_allocated_bytes`, and invoke `process_exit()` to tear down its address space and free its physical frames.
6. **Deadlock Avoidance**: To avoid SLAB lock deadlocks during reclaim, `pmm_alloc` will accept a flag or we will use a CPU-local variable to indicate if we are already inside a SLAB allocator. Alternatively, `slab_reclaim` will use `trylock` on cache locks. `trylock` is the safest architectural choice.

## Rejected Alternatives
- **Asynchronous Reclaim Thread (`kswapd`)**: Rejected because it requires wait queues and blocking primitives which adds complexity. Synchronous direct reclaim is sufficient for this phase.
- **Evicting Anonymous Pages**: Rejected because we have no swap space to store the evicted data.
- **OOM Panic**: Rejected because a general-purpose OS should attempt to kill processes before panicking.

## Deferred Functionality
- Swapping to disk.
- Page cache eviction.
- Advanced OOM scoring (oom_score_adj).
