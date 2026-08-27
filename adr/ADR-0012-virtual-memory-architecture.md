# ADR 0012: Virtual Memory Architecture

## Status
Accepted

## Context
Phase 35 requires the formal definition of Caelum's virtual memory architecture. This includes the canonical layout, the user/kernel boundary, mapping permissions, and the paging depth. This architecture serves as the foundation for the upcoming page table implementation (Phase 36) and memory operations (Phase 37).

## Decision
1. **Paging Hierarchy:** The kernel will mandate 4-Level Paging (48-bit virtual address space). 5-Level Paging (57-bit) is explicitly out of scope to maintain broader hardware compatibility.
2. **User/Kernel Boundary:** 
   - **User Space:** `0x0000000000000000` to `0x00007FFFFFFFFFFF` (256 TB). All user applications operate in this region.
   - **Kernel Space:** `0xFFFF800000000000` to `0xFFFFFFFFFFFFFFFF` (256 TB). The kernel exclusively occupies this region.
   - **Canonical Hole:** `0x0000800000000000` to `0xFFFF7FFFFFFFFFFF`. Dereferencing addresses in this region will generate a #GP (General Protection) fault. It is strictly enforced.
3. **Kernel Address Layout:**
   - **Higher Half Direct Map (HHDM):** Physical memory `0x0` is mapped starting at `0xFFFF800000000000` (provided by Limine).
   - **Kernel Code/Data Base:** The kernel binary itself is loaded at a dynamic offset starting at `0xFFFFFFFF80000000` (top 2GB).
4. **Mapping Permissions:**
   - Permissions are categorized distinctly into: Read (`R`), Write (`W`), Execute (`X`), and User (`U`).
   - The **NX (No-Execute)** bit must be strictly enforced. All data-only allocations (kernel heaps, user heaps, stacks) must have execution disabled.
   - A mapping must never simultaneously be Writable and Executable (W^X policy).
5. **CR3 Switching (Address Space Contexts):**
   - The kernel's upper half (`0xFFFF800000000000`+) must be identical across all user process page tables (PML4s).
   - Thread switching to a new process context relies on swapping the CR3 register to point to the physical address of the target's PML4 (already implemented in Phase 26).

## Rationale
- **4-Level Paging:** 48-bit addressing is universally supported on x86_64, whereas 5-level paging is restricted to newer CPUs (Ice Lake and later) and 256 TB is vastly sufficient for current constraints.
- **Strict NX and W^X:** Mandatory for a secure operating system architecture. It blocks trivial buffer-overflow code execution.
- **Limine Boot Protocol:** The HHDM and Kernel boundaries natively conform to Limine's boot configuration, removing the need for a secondary custom bootloader or massive realignment during early kernel execution.

## Consequences
- Any internal pointer arithmetic or boundary validations must strictly check the 48-bit boundaries.
- User pointers passed via syscalls (Phase 28) must be verified against `0x00007FFFFFFFFFFF` to prevent the user from passing kernel addresses.
- Phase 36 (Page Tables) will only need to implement 4-level traversal mechanisms (PML4 -> PDPT -> PD -> PT).
