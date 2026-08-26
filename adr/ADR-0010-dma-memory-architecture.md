# ADR 0010: DMA Memory Architecture

## Status
Accepted (Phase 33)

## Context
Phase 33 requires defining how the kernel will allocate and manage Direct Memory Access (DMA) memory for device drivers. Devices interact directly with physical memory, bypassing the CPU's MMU. This requires special allocation semantics because devices often have hardware addressing constraints (e.g., 32-bit PCI limits, 24-bit ISA limits), memory contiguity requirements, and distinct cache coherency expectations. Furthermore, modern systems might have an IOMMU, which translates device virtual addresses (IOVA) to physical addresses, relaxing physical contiguity requirements but requiring specific page table management.

We must define the foundational DMA architecture without violating the Phase 31 Physical Memory Manager (PMM) or the Phase 32 Kernel Heap, while avoiding the premature complexity of full Buddy Allocators or active IOMMU drivers (which belong to later phases).

## Decision
1. **DMA Allocator Interface**: We establish a unified `dma_alloc` and `dma_free` interface. It will abstract away the underlying physical memory allocation and the corresponding virtual mappings.
   - `void* dma_alloc(size_t size, uint32_t flags, uintptr_t* out_phys);`
   - `void dma_free(void* virt, size_t size);`
2. **Physical/Virtual Mapping**: For Phase 33, since we already map all physical memory into the higher half via the Higher Half Direct Map (HHDM) (Phase 30), `dma_alloc` will return a virtual pointer derived from the HHDM, and out the corresponding raw physical address to be programmed into the device.
3. **Contiguity Limits**: Because the Phase 31 PMM currently only allocates single 4KB frames, `dma_alloc` will temporarily be limited to a maximum size of 4KB (one page). Any request larger than 4KB will gracefully return `NULL`. Support for multi-page contiguous DMA buffers is deferred to the introduction of a Buddy Allocator or a specialized multi-page contiguous zone allocator.
4. **Hardware Addressing Constraints**: The PMM currently does not distinguish between memory zones (e.g., <4GB vs >4GB). Therefore, devices requiring strictly 32-bit DMA addresses cannot currently be guaranteed a compatible frame if memory >4GB exists. Full memory zoning is explicitly deferred; however, `dma_alloc` will check if the allocated physical address satisfies the device's bounds, returning `NULL` if it doesn't, forcing a clean failure rather than silent memory corruption.
5. **Cache Coherency**: The x86_64 architecture enforces hardware cache coherency for system RAM, meaning standard DMA transfers to RAM do not require explicit software cache flushing. `dma_alloc` will default to returning standard write-back (WB) cached memory. Uncacheable (UC) or Write-Combining (WC) MMIO regions must be mapped specifically when the Virtual Memory subsystem is mature; for now, they are out of scope.
6. **Bounce Buffers**: Bounce buffering (allocating a temporary DMA-safe buffer, DMAing to it, and copying to the user buffer) will be conceptually supported but left unimplemented until memory zoning necessitates it for specific drivers.
7. **IOMMU Interaction**: The architecture acknowledges the eventual presence of an IOMMU. When an IOMMU is supported in the future, `dma_alloc` will transparently map disjoint physical pages into a contiguous IOVA space, and `out_phys` will instead represent the `IOVA` address to be passed to the device.

## Rationale
- **Incremental Complexity**: By limiting DMA allocations to 4KB and failing cleanly for larger allocations or out-of-bounds addresses, we avoid reinventing the PMM in Phase 33. This satisfies the basic requirement to *define* DMA memory and provide a foundational API for simple drivers (like basic network or disk single-page descriptors) without scope creep.
- **Cache Coherency Default**: Relying on x86_64 hardware coherency for standard DMA buffers avoids adding complex cache flushing instructions (like `clflush`) that are unnecessary on modern x86.

## Consequences
- **Device Limitations**: Complex devices requiring massive contiguous rings (e.g., modern NVMe or GPU drivers requiring >4KB continuous physical memory) cannot be developed until a higher-order allocator is introduced.
- **32-bit Devices on >4GB Systems**: Devices with 32-bit physical addressing limits might fail to initialize if the PMM happens to hand them a physical frame above 4GB, as the allocator currently lacks a `DMA32` memory zone. This is a known, acceptable temporary limitation.
