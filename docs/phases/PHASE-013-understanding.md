# PHASE-013-understanding

## Objective
To strictly define the Boot Contract for the Caelum OS. This phase requires defining exactly how the kernel expects to be loaded into memory, the format of the kernel image, its entry point conditions, and the structure of information passed from the bootloader (memory map, framebuffer, ACPI, etc.).

## Scope
- Define the kernel image format (e.g., ELF64).
- Define the entry point state (e.g., CPU mode, paging, registers).
- Define the handoff structures for: memory map, command line, framebuffer, ACPI, boot modules, initramfs, random seed, and firmware information.
- Do NOT prematurely select a kernel implementation language.
- Do NOT implement the UEFI bootloader (deferred to Phase 14).

## Dependencies
- Phase 1-12.
- `HARDWARE_MATRIX.md` constraints (64-bit only: x86_64, AArch64, RISC-V).
- `ADR-0002` (LLVM Toolchain).

## Current State
No mechanism exists for transitioning from raw hardware/firmware execution into the Caelum OS. 

## Problem
Without a strictly defined boot contract, the kernel cannot be developed, as it won't know what state the hardware is in when `_start` is executed, nor where to find essential information like physical memory layouts.

## Requirements
- Evaluate existing boot protocols (Multiboot2, Stivale2, Limine) vs custom protocols.
- Select or define a protocol that meets all 10 requirements listed in Phase 13.
- The protocol must be language-agnostic because the kernel language is unresolved.
- The output is an Architectural Decision Record (`ADR-0003-boot-contract.md`) and a formal `BOOT_CONTRACT.md` specification.

## Architecture
Boot Architecture.

## Alternatives
1. **Multiboot2:** Standard, but legacy-heavy, x86-centric (32-bit entry), and complex to port to modern aarch64/riscv64.
2. **Custom Protocol:** Requires writing a custom UEFI loader from scratch in Phase 14, increasing bootstrap friction significantly.
3. **Limine Boot Protocol:** Modern, natively 64-bit, strictly defines all required structures (memory maps, framebuffers, ACPI, smp, modules), supports x86_64/AArch64/RISC-V natively.

## Assumptions
- We can leverage an existing protocol standard without violating the "no custom firmware ecosystem" rule.

## Unknowns
- N/A

## Risks
- Selecting an x86-specific protocol (like Multiboot) which violates the multi-architecture constraint in `HARDWARE_MATRIX.md`.

## Security Concerns
The boot contract must securely pass entropy (random seed) for early KASLR.

## Testing Strategy
- **Actual Execution:** N/A for Phase 13. Phase 13 explicitly dictates *definition* and *determination*. Phase 14 explicitly dictates *implementation*. Therefore, Phase 13 produces specification documents.
- **Theoretical Validation:** Validating that the selected protocol natively supports all 10 required fields and all 3 target architectures.

## Expected Deliverables
- `adr/ADR-0003-boot-contract.md`
- `BOOT_CONTRACT.md`
- Updates to Phase 13 Completion Report

## Exit Criteria
- [x] Problem is understood
- [x] Requirements are defined
- [x] Alternatives were investigated
- [x] Boot Contract determined (ADR)
- [x] Image format defined
- [x] Entry point defined
- [x] Handoff structures defined
- [x] Unresolved dependencies deferred (Kernel language)
- [x] Scope audit performed
- [x] Exit criteria are satisfied
