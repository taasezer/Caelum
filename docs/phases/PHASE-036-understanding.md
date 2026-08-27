# Phase 36 Understanding: Page Tables

## 1. Objective
Implement the fundamental page table infrastructure for the Caelum OS on x86_64, as defined by `PHASES.md`. This phase establishes the architecture for manipulating 4-level paging structures (PML4, PDPT, PD, PT) directly.

## 2. Relationship to Phase 35
Phase 35 defined the Virtual Memory Architecture (ADR-0012). It mandated 4-level paging (48-bit), defined the canonical bounds, and introduced W^X (Write XOR Execute) policies. Phase 36 is the *technical implementation* of these rules. Phase 36 translates architectural flags (like `VM_PROT_READ`) into hardware-specific x86_64 PTE flags (like `PTE_PRESENT`, `PTE_WRITABLE`, `PTE_NX`).

## 3. Architecture & Hierarchy
The x86_64 4-level hierarchy involves:
- **PML4** (Page Map Level 4): Resolves bits 39-47.
- **PDPT** (Page Directory Pointer Table): Resolves bits 30-38.
- **PD** (Page Directory): Resolves bits 21-29.
- **PT** (Page Table): Resolves bits 12-20.
Each table contains 512 entries of 8 bytes, totaling 4096 bytes (exactly one physical frame) per table.

## 4. Design Decisions (ADR-0013)
- **4-level Paging**: Strongly enforced. 5-level paging is a NON-GOAL.
- **Huge Pages**: Deferred to a future phase (Phase 37+). Phase 36 will only support 4KB pages to ensure minimal complexity while hardening the traversal logic.
- **Allocation**: Page tables will be allocated dynamically using the existing `pmm_alloc()` from Phase 31.
- **HHDM Integration**: Since the kernel operates in the Higher Half Direct Map, accessing a physical frame (like a newly allocated PT) involves adding `hhdm_offset` to its physical address to obtain a usable virtual pointer.

## 5. Security Constraints
- **NX Bit**: The NX (No-Execute) bit (bit 63) must be explicitly managed. Data-only pages must have NX set. Note: To use the NX bit, the EFER MSR's NXE bit must be enabled, but Limine boot protocol guarantees this is already enabled for x86_64.
- **User vs Supervisor**: The `PTE_USER` bit (bit 2) will be strictly derived from Phase 35's `VM_PROT_USER` flag.
- **Canonical Address Validation**: We will assert that addresses passed to mapping functions respect Phase 35 macros (`is_canonical_address()`).

## 6. Implementation Scope
**In-Scope:**
- `paging_create_pml4()`: Allocate and initialize a new top-level PML4, copying the kernel's higher-half mappings.
- `paging_map()`: Map a 4KB virtual address to a physical address with specific `VM_PROT_*` flags.
- `paging_unmap()`: Remove a mapping and invalidate the TLB for that page.
- `paging_get_phys()`: Retrieve the physical address mapped to a virtual address.
- x86_64 PTE flag definitions.

**Out of Scope (NON-GOALS):**
- Higher-level VMO (Virtual Memory Objects) or `mmap()`-like syscalls. (Phase 37+)
- Page fault handling (demand paging, copy-on-write). (Phase 38+)
- Userspace memory allocators.
- Huge Pages (2MB/1GB).

## 7. Interaction with Existing Systems
- **Process/Thread Lifecycle**: Phase 26/29 context switching relies on `current_thread->pml4_phys`. Phase 36 must ensure any newly created PML4 is fully compatible with this `switch.S` ABI.
- **NUMA**: The NUMA-aware allocator `pmm_alloc_node` (Phase 34) may be utilized to allocate page table frames local to the requesting CPU/Process where appropriate.
