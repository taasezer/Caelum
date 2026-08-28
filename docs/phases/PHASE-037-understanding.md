# Phase 37 Understanding: Virtual Memory Objects (VMO)

## Objective
To implement the abstract Virtual Memory mapping layer (VMOs and VMAs) on top of the Phase 36 paging layer. This layer abstracts physical frame allocation and page table manipulation into a unified API for managing a process's virtual address space.

## Concepts
1. **VM Space (`vm_space_t`)**: A container for a process's virtual address space. It holds the physical address of the PML4 (created by Phase 36's `paging_create_pml4()`) and a list of Virtual Memory Areas.
2. **Virtual Memory Area (`vma_t`)**: Represents a contiguous range of mapped virtual addresses within a `vm_space_t`. It points to a VMO and specifies the memory protection flags (`VM_PROT_READ`, etc.) and the offset into the VMO.
3. **Virtual Memory Object (`vmo_t`)**: Represents a backing store of physical memory. A VMO tracks its own size and owns the physical pages backing it. Multiple VMAs can point to the same VMO (Shared Mappings).

## Requirements from Phase 37 Scope
- **map**: `vmm_map(space, vaddr, size, prot, flags)`
- **unmap**: `vmm_unmap(space, vaddr, size)`
- **protect**: `vmm_protect(space, vaddr, size, prot)`
- **remap**: `vmm_remap()` (resizing or moving a VMA)
- **shared mappings**: Multiple VMAs mapping the same VMO.
- **guard pages**: A VMA with `PROT_NONE` that faults on access.
- **copy-on-write (COW)**: Cloning a VMO marks its pages as COW. (Actual faults handled in Phase 38, but VMO flags setup in Phase 37).

## Interaction with Existing Systems
- **Phase 36 (Paging)**: VMA mapping will call `paging_map()` to establish hardware PTEs. VMA unmapping will call `paging_unmap()`.
- **Phase 31 (PMM)**: VMOs will allocate frames via `pmm_alloc()` and free them via `pmm_free()`.
- **Phase 32 (Slab)**: VMA, VMO, and VM Space structures will be allocated from the kernel heap using `kmem_cache_alloc()`.
- **Phase 26/28 (Process)**: The `process_t` structure will be updated to hold a `vm_space_t*` instead of managing `pml4_phys` directly.

## Testing Strategy (Adversarial)
A temporary `vmo_test.c` will be created to execute adversarial tests:
- Valid mapping of an anonymous VMO.
- Mapping invalid sizes (zero, non-page-aligned).
- Mapping across canonical boundaries.
- Attempting to overwrite existing VMAs.
- Proper unmapping and physical page freeing.
- VMO refcounting (shared memory).
- W^X violation rejection.
- OOM handling when PMM is exhausted (simulate or mock).

The temporary test will be called at the end of `smp_init()` just like Phase 36, and completely cleaned up before final completion.
