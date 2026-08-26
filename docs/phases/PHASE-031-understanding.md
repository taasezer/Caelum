# Phase 31 - Physical Page Allocator (Understanding)

## Objective
Implement a robust, concurrent, global physical page frame allocator capable of dynamic allocation and freeing of 4KB pages. The allocator must securely interface with the `LIMINE_MEMMAP_USABLE` bounds defined in Phase 30, seamlessly bootstrap from the early memory allocator, and provide SMP-safe operation across all cores.

## Dependencies
- **Phase 30 (Physical Architecture):** The structural guidelines established in ADR-0008 (Bitmap Allocator, 4KB frames, global spinlock, strict exclusion of reserved zones and address 0x0).
- **Phase 23 (Synchronization):** Requires `spinlock_t` and IRQ-safe acquisition routines (`spinlock_acquire_irqsave`) to ensure SMP/interrupt safety during allocation.
- **Phase 16/30 (Early Memory):** The physical memory map initialized in `early_mem.c` must be correctly analyzed to construct the bitmap metadata.

## Implementation Semantics

### 1. Metadata Design
- **Type:** Global Bitmap.
- **Storage:** A single dynamically-sized bit array mapped into HHDM.
- **Overhead:** Each bit tracks a 4KB physical frame. (e.g., 8 bytes track 256KB; 32KB tracks 1GB).
- **Initialization:** The bitmap must be zeroed entirely (meaning "free"). Wait, the initial state is that we mark the HIGHEST usable address, calculate total frames, then default the entire bitmap to `1` (RESERVED/USED). Then we strictly iterate over ONLY `LIMINE_MEMMAP_USABLE` entries from the Limine memmap and clear (`0`) the bits corresponding to those specific ranges. This guarantees that physical holes, firmware ranges, and MMIO are implicitly locked out forever.
- **Overlap Exclusion:** The memory used to store the bitmap itself MUST be allocated via `early_alloc_page()` (or equivalent bump) and then implicitly locked out (or explicitly set to `1` in the bitmap) so the allocator doesn't hand out its own backing memory.

### 2. Allocation & Free (pmm_alloc, pmm_free)
- **State Representation:** Bit `0` = FREE, Bit `1` = USED.
- **Allocation:** Scans the bitmap for the first `0`. Uses bitwise operations (`__builtin_ffsll` or similar) for 64-bit chunk scanning to maximize speed. Flips bit to `1`, returns physical address.
- **Free:** Given a physical address, calculates frame index `(phys / 4096)`. Validates bounds (cannot exceed max frame). Flips bit to `0`. 
- **Zeroing:** A flag or separate function (e.g., `pmm_alloc_zero()`) should zero the returned page via its HHDM offset, preventing data leaks across allocations.

### 3. Concurrency
- `pmm_lock`: A global spinlock.
- Operations MUST be `irqsave`/`irqrestore` safe, preventing race conditions or deadlocks if physical memory is requested from an interrupt handler in the future.

### 4. Early Allocator Handoff
- Before `pmm_init()` finishes, it must mark all frames returned by `early_alloc_page()` up to that point as USED (`1`). 
- This guarantees memory already holding the boot-time PML4, HHDM structures, and the bitmap itself are permanently protected.

### 5. Failure & Exhaustion
- If the bitmap is full, return `-1` (`0xFFFFFFFFFFFFFFFF`) or `0x0` depending on error semantics. ADR-0008 specifies physical address 0 is reserved. Returning `0x0` as an error indicator (NULL) is a strong convention that is compatible with userspace. We will return `0x0` on Out of Memory (OOM).
- `pmm_free(0)` must be a safe no-op.

### 6. Explicit Non-Goals
- Phase 32 (Slab/Per-CPU cache).
- Phase 35/36 (Virtual memory/page faults).
- Demand paging / swapping / NUMA.
- Contiguous huge-page allocations (this can be bolted onto the bitmap later, but Phase 31 only strictly requires single-frame allocation).

## Testing Strategy & Adversarial Scenarios
1. **Bootstrap Validity:** Verify the bitmap backing structure does not overwrite the bootloader or early PML4.
2. **Alignment & Bounds:** Verify returned physical addresses are strictly 4096 aligned and belong to `LIMINE_MEMMAP_USABLE`.
3. **Double Free:** Verify `pmm_free` detects double freeing or just safely idempotently sets `0`. (Idempotency is safer).
4. **Exhaustion:** Run an adversarial loop allocating every single frame until OOM (`0x0`), ensuring the kernel does not crash. Then free them and verify we can reallocate.
5. **SMP Races:** Boot SMP and run parallel allocation loops from multiple CPU cores simultaneously. Verify total free counts remain correct without race conditions.
