# ADR 0014: Virtual Memory Object (VMO) Architecture

## Status
Accepted

## Context
Phase 37 requires the implementation of a higher-level Virtual Memory abstraction on top of the Phase 36 paging layer. We need an architecture to manage address spaces, mapping contiguous ranges of virtual memory, tracking page protections, handling shared memory, and abstracting the underlying physical pages via VMOs (Virtual Memory Objects) and VMAs (Virtual Memory Areas).

## Decision
1. **Separation of Concepts:**
   - **VMO (Virtual Memory Object):** Represents a backing store of physical memory. A VMO tracks its own physical pages, length, and potentially copy-on-write status. It is independent of any specific address space.
   - **VMA (Virtual Memory Area):** Represents a contiguous range of virtual addresses mapped within a specific process address space (`vm_space_t`). A VMA points to a VMO (or is anonymous) and tracks the access protections (`VM_PROT_READ`, `VM_PROT_WRITE`, etc.) and the starting virtual address.
   - **VM Space (`vm_space_t`):** Represents the entire user address space for a process, containing a linked list or tree of VMAs, and the physical address of the hardware PML4.

2. **VMO Types:**
   - **Anonymous:** Backed by dynamically allocated physical pages (e.g., heap, stack).
   - **Physical:** Backed by a specific contiguous hardware physical range (e.g., MMIO, framebuffers).

3. **Page Fault Handling (Deferred):**
   - While Phase 38 will implement demand paging and page faults, the VMO architecture in Phase 37 must support immediate allocation (e.g., allocating all pages at map time) or leave the structures ready for lazy allocation. For Phase 37, we will eagerly allocate physical pages when a VMO is created or mapped, as demand paging is explicitly reserved for Phase 38.

4. **Shared Mappings:**
   - Multiple VMAs (in different `vm_space_t` instances) can point to the same VMO. VMOs will be reference-counted (`kobject` or custom refcount).

5. **Copy-on-Write (COW):**
   - When a VMO is cloned (e.g., during `fork`), the pages are marked read-only in both the original and clone. A write fault (Phase 38) will copy the page. For Phase 37, we will define the `vmo_clone()` interface and the VMO internal flag `VMO_FLAG_COW`.

## Rationale
- This dual architecture (VMA + VMO) closely mirrors Mach, FreeBSD, and macOS, providing a clean separation between "where memory is mapped in the virtual address space" (VMA) and "what memory is actually backing it" (VMO).
- It allows trivial implementation of shared memory (two VMAs pointing to the same VMO).
- Eager allocation satisfies Phase 37 requirements without overstepping into Phase 38 (Page Faults).

## Consequences
- The `process_t` structure must be updated to include a `vm_space_t*`.
- The `paging_map` and `paging_unmap` from Phase 36 will be invoked by the VMA logic.
- VMOs will own the physical pages and call `pmm_free` upon destruction.
