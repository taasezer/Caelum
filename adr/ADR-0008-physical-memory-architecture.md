# ADR 0008: Physical Memory Architecture

## Status
Accepted

## Context
As part of Phase 30, we must establish the physical memory architecture before implementing a global page frame allocator in Phase 31. We need to determine how to track physical memory frames, what regions are considered usable, how to manage fragmentation, and how to interface with Limine's boot protocol.

## Decision
1. **Allocator Type:** We will use a global Bitmap Allocator for tracking physical page frames. Each bit corresponds to a 4KB physical frame.
2. **Page Size:** The base tracking size is 4096 bytes (4KB). Huge pages (2MB, 1GB) will be allocated by finding contiguous clear bits in the bitmap.
3. **Memory Map Authority:** The Limine Boot Protocol memory map is the absolute authority. Only regions explicitly marked as `LIMINE_MEMMAP_USABLE` will be allocated. `BOOTLOADER_RECLAIMABLE` will be treated as reserved for the immediate future to prevent bootloader metadata corruption.
4. **Hardware Reservations:** The allocator must inherently trust Limine's marking of ACPI, Framebuffer, and Kernel/Module segments as non-usable. No secondary filtering will be applied to those regions, as Limine guarantees they are outside the `USABLE` bounds.
5. **Physical Address 0:** Physical Address `0x0` is hardcoded as reserved to prevent `NULL` dereferences from being silently considered valid physical allocations.
6. **SMP Concurrency:** Physical allocations in Phase 31 will be synchronized using a global spinlock. Per-CPU caches (slab/slub) are deferred to Phase 32.

## Rationale
- **Bitmap Allocator:** A bitmap has the lowest metadata overhead (1 bit per 4KB frame = ~32KB overhead per 1GB RAM). It ensures predictable cache performance and allows for relatively fast contiguous allocation scanning, which is required for DMA and huge pages.
- **Reserved Bootloader Memory:** Reclaiming bootloader memory is complex because Limine places critical requests (like the memory map itself) inside that memory. Deferring its reclamation ensures safety during early kernel phases.

## Consequences
- Physical memory allocation will be slightly slower compared to a buddy allocator, but the predictable low overhead simplifies the early architecture.
- A global spinlock will introduce contention on heavily loaded SMP systems until Phase 32 introduces per-CPU object caches.
