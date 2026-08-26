# Phase 32 Completion Report: Kernel Heap (kmalloc)

## Status: COMPLETED (Independently Audited)

Phase 32 successfully introduced a dynamic Kernel Heap (`kmalloc` and `kfree`) using a slab-based allocator. The allocator leverages the Physical Memory Manager (PMM) to request 4KB physical frames, mapping them into the higher-half via HHDM. By implementing a zero-overhead (no global `struct page` array) slab allocation scheme, the kernel can rapidly allocate and free small, frequently used dynamic objects securely.

### Implementation Details
- **API Surface**: `kmem_cache_create`, `kmem_cache_alloc`, `kmem_cache_free`, `kmalloc`, and `kfree` have been fully implemented.
- **Cache Definitions**: Caches support precise sizes and alignments.
- **Generic Heap**: The `kmalloc` subsystem provides an array of pre-initialized generic object caches for typical sizes (16, 32, 64, 128, 256, 512, 1024, and 2048 bytes).
- **Physical Memory Integration**: When a slab is created, a single 4KB frame is fetched directly from the PMM. The `slab_header` is placed at the 0-offset of this frame.
- **Security & Reliability**: 
  - All objects returned by `kmalloc` are explicitly zeroed to prevent information leaks.
## Exit Criteria Checklist
- [x] `kmem_cache_create`, `kmem_cache_alloc`, and `kmem_cache_free` are fully functional.
- [x] `kmalloc` and `kfree` operate correctly across predefined generic cache sizes.
- [x] A temporary adversarial test suite executes and passes.
- [x] No `static` allocation structures are broken by the introduction of the heap.
- [x] ADR-0009 was formally drafted to document the memory-saving in-page metadata architecture.
- [x] The implementation is audited and documented in `PHASE-032-report.md`.
