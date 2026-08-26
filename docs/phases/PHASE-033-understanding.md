# Phase 33: DMA Memory (Understanding)

## Objective
The objective of Phase 33 is to define the architecture and constraints for DMA-safe memory allocation, physical-to-virtual mappings for hardware interaction, cache coherency models, bounce buffer requirements, and future IOMMU interaction. This phase primarily architects how device drivers will safely acquire and utilize memory that is accessible by both the CPU and external hardware peripherals without violating the guarantees established in prior memory management phases.

## Exact Phase 33 Requirements (from PHASES.md)
Define:
- DMA-safe allocation
- physical/virtual mappings
- cache coherency
- bounce buffers
- IOMMU interaction

## Dependencies & Interactions
- **Phase 30 (Physical Memory Architecture)**: DMA memory must respect the 4 KiB page model and memory zones. Devices with physical addressing limits (e.g., 32-bit DMA) must be accommodated by ensuring physical frames are drawn from compatible memory ranges.
- **Phase 31 (PMM)**: The PMM is the ultimate source of physical frames. If DMA requires contiguous multi-page physical allocations, the PMM must either support it or DMA must be limited to scatter-gather or single-page allocations until a buddy allocator is introduced.
- **Phase 32 (Kernel Heap)**: `kmalloc` slabs are backed by 4KB frames and mapped in the higher-half. While `kmalloc` memory is physically contiguous up to the object size, it is *not* guaranteed to be DMA-safe for devices with addressing limits unless the underlying PMM specifically allocated it from a DMA-friendly zone. It also may suffer from cache alignment issues if the object shares a cache line with other unrelated data.

## Implementation Boundaries (Explicitly Out of Scope)
- **Phase 34 (NUMA)**: NUMA-aware DMA allocation is deferred.
- **Phase 35-39 (Virtual Memory)**: User-space DMA mapping and demand-paging interactions are out of scope.
- **IOMMU Implementation**: While we must *define* the interaction, implementing a full IOMMU driver (e.g., Intel VT-d or AMD-Vi) is out of scope for this phase.
- **Full Buddy Allocator**: If we require >4KB contiguous DMA buffers, a full system buddy allocator belongs in a broader redesign (or Phase 40+), though a specialized DMA allocator or multi-page PMM extension might be minimally introduced if strictly necessary.

## Architectural Considerations
1. **DMA-Safe Allocation**: 
   - Memory must be physically contiguous if IOMMU is absent or not supported by the device.
   - Devices may have address space limitations (e.g., 24-bit ISA DMA, 32-bit PCI DMA). The PMM currently does not differentiate memory zones.
2. **Cache Coherency**:
   - x86_64 architecture enforces hardware cache coherency for standard memory operations, but uncached mappings (e.g., for memory-mapped I/O) are sometimes necessary.
   - For DMA buffers, x86_64 bus snooping typically handles coherency, but the allocator API must support requesting uncacheable (UC) or write-combining (WC) pages for MMIO.
3. **Bounce Buffers**:
   - Required when a device cannot address the physical memory where a buffer resides (e.g., a 64-bit physical address passed to a 32-bit DMA controller). The kernel must allocate a compatible "bounce buffer", copy the data, perform DMA, and copy back.
4. **IOMMU Interaction**:
   - If an IOMMU is present, physically contiguous memory is not strictly required because the IOMMU translates contiguous I/O Virtual Addresses (IOVA) to scatter-gather physical pages. The architecture must abstract DMA mapping to support both direct physical translation (no IOMMU) and IOVA translation (IOMMU).

## Proposed API/ABI
A minimal foundational API for drivers:
- `void* dma_alloc(size_t size, uint32_t flags, uintptr_t* out_phys);`
- `void dma_free(void* virt, size_t size);`
*(These might be stubbed or minimally implemented depending on PMM capabilities).*

## Failure Scenarios & Adversarial Strategy
- **Zone Exhaustion**: If a driver requests 32-bit DMA memory and all RAM < 4GB is exhausted, it must gracefully fail or transparently fall back to bounce buffers.
- **Cache Line Sharing**: If a DMA buffer shares a cache line with non-DMA data, hardware coherency could theoretically cause tearing or corruption on non-x86 platforms. Allocations must be cache-line aligned.
- **Contiguity Violations**: Requesting a 16KB DMA buffer when the PMM only guarantees 4KB contiguity.

## Exit Criteria
1. Define the DMA architectural decisions in a formal ADR (`ADR-0010-dma-memory-architecture.md`).
2. Implement basic single-page `dma_alloc` / `dma_free` interfaces relying on the PMM.
3. Validate that PMM, Heap, and SMP guarantees remain completely intact.
4. Clean any temporary test infrastructure.
