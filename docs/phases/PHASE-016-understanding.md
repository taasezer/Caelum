# PHASE-016-understanding

## Objective
Implement early memory initialization for Caelum. This phase bridges the gap between hardware execution (established in Phase 15) and the higher-level kernel memory manager. It must consume the hardware memory map, establish an early physical page allocator, and construct the initial OS-controlled page tables to replace the bootloader's provisional paging structures.

## Scope
- Consume the firmware memory map provided by the bootloader (Limine).
- Reserve the kernel image and boot structures in the memory map.
- Establish an early physical allocator (bump allocator).
- Establish initial page tables (PML4) to map the kernel and physical memory, and load them into `CR3`.
- Write the logic in C11 as a bootstrap implementation (as assembly is unfeasible for page table generation and struct parsing) while strictly adhering to `SOURCE_GOVERNANCE.md`. 
- **Phase Scope Lock:** Do not implement the final generic heap/VMM (Virtual Memory Manager) subsystems. Do not parse ACPI (Phase 17). 

## Dependencies
- Phase 14 / 15 (Verified Boot Path and Early CPU Init).
- Limine boot protocol (`limine.h`).

## Current State
The kernel executes in x86_64 long mode using page tables constructed by Limine. Limine also provides a memory map and a direct mapping of all physical memory in the higher half.

## Problem
The kernel cannot rely on the bootloader's page tables indefinitely, nor can it dynamically allocate memory without knowing what physical RAM is available. It must take ownership of physical memory and paging before it can spawn processes, map MMIO, or implement a final virtual memory manager.

## Requirements
- Issue a Limine memory map request to obtain the layout of physical RAM.
- Issue a Limine kernel address request to obtain the kernel's physical and virtual addresses.
- Issue a Limine HHDM (Higher Half Direct Map) request to obtain the offset for physical memory access.
- Build a bump allocator that doles out 4096-byte frames from `LIMINE_MEMMAP_USABLE` regions.
- Allocate and populate a new PML4 table that maps:
  1. The kernel (using the addresses from the kernel address request).
  2. The physical memory direct map (HHDM).
- Load the new PML4 into `CR3`.
- Output a success string to `COM1` upon successfully reloading `CR3`.

## Architecture
- `kernel/arch/x86_64/early_mem.c`: C module to parse the Limine requests, implement the bump allocator, and build the page tables.
- `kernel/arch/x86_64/early_mem.h`: Header for `early_mem.c`.
- `kernel/arch/x86_64/boot.S`: Modified to place the Limine requests in the `.limine_reqs` section and to call the C entry point (`early_mem_init`).
- `build.sh`: Add `early_mem.c` to the Clang compilation step. Include `limine.h` in the include path.

## Testing Strategy
- Compile and link `early_mem.o` into the kernel ELF.
- Run QEMU.
- Verify that `CAELUM MEMORY INIT SUCCESS` is outputted to the serial port after `CR3` is reloaded with the OS-controlled page table.

## Exit Criteria
- [x] Problem is understood
- [x] Requirements are defined
- [x] Consume firmware memory map
- [x] Reserve kernel image and boot structures
- [x] Establish early allocator
- [x] Establish initial page tables
- [x] Compile and link C bootstrap code
- [x] QEMU verification executed (CR3 reload tested)
- [x] Phase Scope Lock maintained
- [x] Exit criteria satisfied
