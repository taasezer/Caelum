# Phase 30 - Physical Memory Architecture (Understanding)

## Objective
Establish the canonical physical memory architecture for Caelum, defining the page frame representation, bootloader memory hand-off semantics, memory zones, alignment, allocation policies, and reservations, prior to implementing the functional physical page allocator in Phase 31.

## Requirements (from PHASES.md)
Define:
- Page size
- Physical frames
- Memory zones
- Reserved memory
- Firmware memory
- Allocation policy
- Fragmentation strategy

## Dependencies
- **Phase 13 (Boot Contract):** Relies on the Limine memory map and HHDM (Higher Half Direct Map).
- **Phase 16 (Early Memory):** The current `early_mem.c` allocator bump-allocates 4KB pages from `LIMINE_MEMMAP_USABLE` regions.
- **Phase 26 (Context Switching):** Relies on physical PML4 allocation for CR3 context switching and thread stacks.

## Memory Architecture

### 1. Page Size & Alignment
- **Base Page Size:** 4096 bytes (4KB).
- **Huge Pages:** Support for 2MB and 1GB huge pages is architecturally anticipated for VM architecture (Phase 35), but physical tracking operates at the 4KB base frame level.
- **Alignment:** All physical memory allocations MUST be 4096-byte aligned.

### 2. Physical Address & Frame Representation
- A Physical Frame Number (PFN) is defined as `Physical Address >> 12`.
- Given the x86_64 architecture limits (up to 52-bit physical addresses), a PFN natively fits within a 64-bit integer, and physical addresses are strictly treated as opaque `uint64_t`.

### 3. Memory Map & Reservations (Limine Boot Protocol)
The system receives the physical memory map from the bootloader (Limine). The architecture categorizes memory as follows:
- **LIMINE_MEMMAP_USABLE:** The ONLY regions from which the general page allocator will draw.
- **LIMINE_MEMMAP_BOOTLOADER_RECLAIMABLE:** Memory that can be reclaimed after bootloader structures (like the memory map itself and kernel file data) are no longer needed. (For simplicity, Caelum will currently treat this as RESERVED to avoid complex reclaim lifecycle dependencies until strictly necessary).
- **LIMINE_MEMMAP_RESERVED, ACPI_RECLAIMABLE, ACPI_NVS, BAD_MEMORY, FRAMEBUFFER, EXECUTABLE_AND_MODULES:** Strictly reserved. The allocator will NEVER allocate from these regions. 
- **Physical Address 0:** Explicitly avoided (even if marked usable) to catch NULL physical address bugs.

### 4. Early Allocator Handoff
- The `early_mem.c` allocator currently bumps pointers within usable segments.
- The Phase 31 Physical Page Allocator will need to initialize its tracking structures (e.g., a bitmap) *using* the early allocator or directly placing it in a known usable region.
- Once initialized, the page allocator will absorb the remaining usable memory.

### 5. Memory Zones
For initial architecture on x86_64:
- **Normal Zone:** All usable memory mapped via HHDM (Higher Half Direct Map).
- **DMA Zone (Future):** Memory < 4GB for legacy devices. The initial architecture does not require strict hardware-enforced zoning, but the allocator should allocate from higher memory downwards, leaving lower memory intact for potential future DMA constraints.

### 6. Allocation Policy & Fragmentation Strategy
- **Policy:** A global bitmap-based allocator is chosen for its low metadata overhead (1 bit per 4KB frame = ~32KB overhead per 1GB RAM) and predictable cache behavior.
- **Fragmentation:** Physical fragmentation is acceptable for userspace pages. Kernel contiguous physical allocations (for DMA or huge pages) will rely on finding contiguous spans in the bitmap. 

### 7. SMP Implications
- Physical page allocation is an exclusively kernel-level, shared resource operation.
- In Phase 31, it will require a global spinlock. Per-CPU physical caches (like Linux's PCP) are deferred to a later phase (Phase 32 Kernel Heap) if performance necessitates it.

## Exit Criteria
1. Define the architecture (This document & ADR).
2. Audit the current `early_mem.c` to ensure it does not violate these bounds.
3. Validate that `early_mem.c` safely handles boundaries without overlap or truncation.
4. Establish the blueprint for Phase 31.
