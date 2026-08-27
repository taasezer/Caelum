# Phase 35 Understanding: Virtual Memory Architecture

## 1. Objective
Define the Virtual Memory Architecture for the Caelum OS. This phase does *not* require implementing page table manipulation functions (which are explicitly reserved for Phase 36) or memory operations like map/unmap (Phase 37). It establishes the formal architectural boundaries, virtual address space layout, and mapping permissions to serve as the blueprint for subsequent Virtual Memory implementation phases.

## 2. Requirements from PHASES.md
Define:
- Virtual address space
- User/kernel separation
- Canonical addressing (x86_64)
- Kernel mapping (Higher Half, Direct Map)
- Page table hierarchy (4-level or 5-level decisions)
- Mapping permissions (R, W, X, User vs Supervisor)

## 3. Existing Architecture & Constraints
- **Higher Half Direct Map (HHDM)**: Established in ADR-0008, Limine maps physical memory starting at `0xFFFF800000000000`. The VM architecture must integrate with this.
- **Kernel Location**: The kernel itself is mapped at a specific higher-half address by Limine (typically `0xFFFFFFFF80000000`).
- **Physical Memory Manager (Phase 31)**: Operates strictly on 4KB frames, returning physical addresses.
- **NUMA (Phase 34)**: PMM respects node-local allocations; the VM must be able to request page tables from the local node where beneficial.

## 4. Implementation Boundaries
**In Scope for Phase 35**:
- Create `ADR-0012-virtual-memory-architecture.md` to formalize the address space layout, page table depth, and permissions.
- Create stub headers/definitions for virtual address constants (e.g., `kernel/include/vmm.h` or `kernel/include/vm_layout.h`) defining the bounds of user space vs kernel space, canonical holes, etc.
- Document permissions flags (Read/Write/Execute/User).

**Out of Scope (Non-Goals)**:
- Writing the actual page table walker/allocator (Phase 36).
- Creating new mappings or `mmap`-like APIs (Phase 37).
- Handling page faults (Phase 38).
- Userspace memory allocations.

## 5. Security & Isolation Boundaries
- **User vs. Kernel Separation**: The split must be mathematically defined and strictly enforced. User space operates in the lower canonical half, while kernel space operates in the upper canonical half.
- **Canonical Addressing**: x86_64 48-bit addressing inherently mandates a "canonical hole" between `0x00007FFFFFFFFFFF` and `0xFFFF800000000000`. The design must forbid usage of non-canonical addresses.
- **Execution Prevention (NX/XD)**: The architecture must mandate NX (No-Execute) for data regions to prevent execution of arbitrary buffers.

## 6. SMP Implications
- Shared kernel space: The upper half is identical across all threads/cores.
- Per-process address spaces (CR3 switching) have already been accounted for in Phase 26 (`thread_switch` loads `pml4_phys`).
- TLB invalidation (shootdowns) is architecturally necessary when page tables are modified, though implementation of shootdowns will occur in later phases.

## 7. Adversarial Test Strategy
- **Constant Validation**: Create an audit hook that explicitly validates the canonical boundaries defined in headers to ensure they do not overlap.
- **Math Verification**: A static test evaluating macros/inline functions that check `is_user_address(addr)` and `is_kernel_address(addr)` using hostile values (e.g., non-canonical holes, kernel pointers from user, null pointers).

## 8. Completion Criteria
- ADR for Virtual Memory Architecture is reviewed, finalized, and committed.
- Central VM layout constants and permission definitions are committed in C headers.
- Basic adversarial math tests prove the address boundaries function safely.
- No bleeding into Phase 36 (no `vmm_map_page()` implementations).
