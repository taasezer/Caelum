# Phase 32 - Kernel Heap (Understanding)

## Objective
Implement a dynamic Kernel Heap (`kmalloc` and `kfree`) using a slab/slub-like allocator for efficient management of small, frequently used kernel objects, mitigating fragmentation and improving allocation speed.

## Exact Requirements from PHASES.md
Define and implement:
- slab/slub-like allocator
- object caches
- general heap
- per-CPU caches
- fragmentation
- allocation failure

## Dependencies
- **Phase 31 (PMM):** Provides the underlying 4KB physical frames via `pmm_alloc()` and `pmm_free()`. The heap must rely exclusively on these functions for backend memory.
- **Phase 30 (Physical Architecture):** HHDM (Higher Half Direct Mapping) is used to translate physical frames returned by PMM into usable virtual addresses for the kernel heap.
- **Phase 23 (Synchronization):** `spinlock_t` and `irqsave` variants are required to protect global cache lists from SMP data races and interrupt preemption.
- **CPU Local Data:** Access to `GS.base` to identify the current CPU for per-CPU caching structures.

## Relevant Existing Architecture
- C-based Object Model (`ADR-0004`) requires dynamic allocation for `kobject` inheritance, which will transition from static arrays to dynamic heap allocation in later phases. Currently, threads and processes use static arrays; Phase 32 provides the engine to move them to dynamic allocation later.
- No `struct page` array exists, meaning `kfree(ptr)` cannot perform an O(1) lookup to find the slab metadata associated with a raw pointer unless metadata is stored predictably.

## Design Assumptions & Boundaries
- **Physical Memory:** PMM yields 4KB aligned physical frames.
- **Virtual Memory:** HHDM provides a contiguous 1:1 mapping of physical memory in the higher half. We do not yet have a dynamic virtual memory allocator (vmalloc) or paging subsystem (Phase 35/36). The kernel heap operates purely on HHDM-mapped physical frames.
- **Page Table Assumptions:** The kernel heap operates independently of user address spaces and does not modify page tables.
- **Kernel/User Separation:** Heap allocations are strictly kernel-space. They must not be accessible to Ring 3.
- **Implementation Boundaries (Slab Design):**
  - We will implement a slab allocator where each slab is backed by a single 4KB PMM frame.
  - Slab metadata (`struct slab_header`) will reside at the very beginning of the 4KB frame. Thus, `kfree(ptr)` can locate the slab metadata via `(uint64_t)ptr & ~0xFFF`.
  - A magic number will be embedded in the slab header to definitively identify valid slab frames and prevent corruption.
- **Per-CPU Caches:** We will introduce a basic per-CPU cache abstraction layer to fulfill the requirement, but to prevent premature complexity, the initial implementation may heavily rely on the global shared slabs while establishing the API interface for lockless per-CPU freelists.
- **Out-of-Scope:**
  - Dynamic virtual memory mapping (`vmalloc`).
  - Demand paging or swapping.
  - User-space heap (`malloc`).
  - Complex NUMA awareness.

## Expected Failure Paths & Resource Exhaustion
- If `pmm_alloc()` returns `NULL` (OOM), the slab allocator must gracefully propagate the `NULL` return value up through `kmalloc()`.
- The system must not panic on allocation failure unless explicitly requested by a higher-level caller.

## SMP Considerations
- The global caches (lists of slabs) will be protected by fine-grained spinlocks.
- The per-CPU caches, once activated, will allow lockless allocation/freeing for the common case by relying on CPU-local freelists accessed via `GS.base` (with interrupts disabled to prevent preemption to another CPU during allocation).

## Testing Strategy
- **Functionality:** Allocate and free objects of various sizes (16, 32, 64, 128, 2048) and verify data integrity by writing/reading patterns.
- **Adversarial:** 
  - Exhaust the PMM by repeatedly calling `kmalloc()` and ensure `NULL` is returned gracefully.
  - Cross-CPU free: Allocate on CPU 0, free on CPU 1 (ensure global slab spinlocks prevent corruption).
  - Unaligned free: Pass an invalid pointer to `kfree()` to verify the magic number check prevents a kernel panic.
  - Fragmentation: Allocate many objects, free every other object, and allocate again to verify internal fragmentation lists are reused.

## Regression Requirements
- Existing physical memory guarantees must remain intact.
- SMP initialization and Context Switching (which use HHDM and GS.base) must not be corrupted by heap operations.

## Exit Criteria
- `kmem_cache_create`, `kmem_cache_alloc`, and `kmem_cache_free` are fully functional.
- `kmalloc` and `kfree` operate correctly across predefined generic cache sizes.
- A temporary adversarial test suite executes and passes.
- No `static` allocation structures are broken by the introduction of the heap.
- The implementation is audited and documented in `PHASE-032-report.md`.
