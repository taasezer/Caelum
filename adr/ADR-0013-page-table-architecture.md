# ADR 0013: Page Table Architecture

## Status
Accepted

## Context
Phase 36 requires the implementation of hardware page tables to support Caelum's Virtual Memory Architecture (Phase 35). We need to determine the hardware mechanisms, API boundaries, and initialization logic for managing page tables on x86_64, ensuring integration with the Physical Memory Manager (PMM) and Higher Half Direct Map (HHDM).

## Decision
1. **Hardware Implementation**: The kernel will manage page tables via a standard 4-level x86_64 hierarchy (PML4, PDPT, PD, PT).
2. **Page Size Support**: The system will support exclusively 4KB page frames in Phase 36. Huge pages (2MB, 1GB) are deferred to future phases (Phase 37+). Attempting to map regions with huge-page flags will be explicitly rejected by the implementation.
3. **PML4 Synchronization**: The upper half of the address space (`0xFFFF800000000000` to `0xFFFFFFFFFFFFFFFF`), which includes the HHDM and kernel text/data, must be universally identical across all user process PML4s. When a new PML4 is created, it will structurally copy the kernel's PML4 pointers (entries 256-511).
4. **Allocation**: Page tables (internal PDPT, PD, PT frames) will be allocated dynamically on-demand during mapping operations using the Phase 31 PMM (`pmm_alloc()`). The newly allocated physical frames will be zeroed automatically by `pmm_alloc()` to prevent unintended mappings.
5. **No Recursive Paging**: Caelum will not use the recursive paging trick. Instead, since all physical memory is mapped linearly in the HHDM, the kernel will modify page tables by accessing their physical addresses shifted by the `hhdm_offset`. This simplifies the API and prevents mapping exhaustion.
6. **NX Bit**: The architecture explicitly manages the NX (No-Execute) bit. Mappings default to NX unless `VM_PROT_EXECUTE` is requested.

## Rationale
- **4KB Strictness**: Adopting only 4KB pages initially reduces the complexity of handling intermediate allocations and fragmentation. Huge pages introduce TLB complexities and fragmentation concerns better handled by Phase 37 memory objects.
- **HHDM over Recursive Paging**: The Limine bootloader provides a robust Higher Half Direct Map. Modifying page tables via HHDM `(virtual = physical + hhdm_offset)` is O(1), highly readable, and mathematically straightforward, obsoleting the older x86 recursive paging technique.
- **Top-Level Synchronization**: Copying the top-level PML4 entries guarantees that the kernel itself and hardware structures (like APIC, LAPIC) remain addressable without requiring manual synchronization of deeper page directory layers when the kernel allocates memory.

## Consequences
- Every new process creation will require a full 4KB PML4 allocation.
- Mapping a single 4KB page might require allocating up to 3 additional physical frames (PDPT, PD, PT) if the region is entirely sparse, resulting in potential PMM exhaustion handling requirements.
- The `vmm_map` function must correctly serialize concurrent access if we allow multi-threaded mapping within a single address space in future phases (locking mechanisms will be introduced in Phase 37).
