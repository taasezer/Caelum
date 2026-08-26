# Phase 31 - Physical Page Allocator (Final Report)

## Verdict: PASS

## Summary of Accomplishments

Phase 31 successfully implemented a global, concurrent physical page allocator built directly atop the Phase 30 architectural constraints. The memory allocator uses a robust bitmap data structure that properly encapsulates and hands off bootloader/early allocations.

1. **Implementation (`pmm.c`, `pmm.h`):** 
    - Created the core global bitmap allocator.
    - Implemented `pmm_init()`, `pmm_alloc()`, and `pmm_free()`.
    - Memory for the bitmap itself is dynamically provisioned from the early contiguous bump allocator (`early_alloc_pages`), guaranteeing self-hosting integrity without fixed limits.
    - Implemented fast-scan tracking via `pmm_last_scanned` to minimize allocation overhead.
    
2. **Early Allocator Integration:** 
    - The PMM correctly defaults all physical memory to `USED` (1), explicitly locking out ACPI, memory-mapped I/O, firmwares, and hardware gaps.
    - It then exclusively iterates over `LIMINE_MEMMAP_USABLE`.
    - Critically, the PMM reads `early_mem_get_alloc_next()` to avoid freeing any frames already given out by `early_alloc_page()` (such as the early PML4, HHDM PDPs, and the PMM bitmap itself), entirely preventing double allocation and metadata corruption.

3. **Concurrency and Zeroing Guarantees:** 
    - Physical allocations are completely SMP safe. All operations are protected by `spinlock_acquire_irqsave()`, making them immune to interrupt deadlocks and multi-core race conditions.
    - `pmm_alloc()` explicitly zeros every frame via its HHDM mapping before returning it, strictly preventing data leaks across allocation bounds as required by the phase specification.

4. **Phase Re-Integrations:** 
    - Replaced all post-initialization dynamic calls to `early_alloc_page()` within the kernel (`smp.c` and `process.c`) with `pmm_alloc()`.
    - Refactored `process.c` error checks to properly handle the new Phase 30/31 physical memory architecture standard where out-of-memory (OOM) returns `NULL` (`0x0`) instead of `(void*)-1`.

## Adversarial Verification & Clean Up
- An embedded exhaustive test within `pmm_init()` was executed before cleanup. It continually called `pmm_alloc()` until physical exhaustion, proving that OOM guarantees were upheld without crashing.
- After exhaustion, it validated `pmm_free` and `pmm_alloc` interoperability by successfully recovering and reusing freed pointers.
- Upon successful execution, the test payload was aggressively scrubbed from the codebase to restore production purity.
- A final automated build (`bash build.sh`) and QEMU run confirmed successful context switching, ACPI discovery, and SMP core wake-ups, verifying complete operational integrity under load.

## Next Steps
With dynamic physical frame provisioning secured, the OS kernel can proceed to Phase 32 (Kernel Heap) or VM implementation (Phase 35/36), depending on subsequent phase scheduling requirements.
