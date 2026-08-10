# PHASE-014-understanding

## Objective
Implement the first boot path for Caelum. This phase transitions from specification to actual implementation. The goal is to produce a bootable x86_64 ISO image using the Limine Boot Protocol (`ADR-0003`) and successfully boot it in QEMU to execute a minimal `_start` kernel stub.

## Scope
- Implement a minimal kernel stub (`kernel/arch/x86_64/boot.S`).
- Implement the kernel linker script (`kernel/arch/x86_64/linker.ld`).
- Implement the bootloader configuration (`limine.conf`).
- Implement the Reproducible Build Environment (`Dockerfile.buildenv`) containing Clang, LLD, and QEMU.
- Actually compile the kernel into an ELF artifact.
- Actually package the ELF and Limine into a bootable ISO.
- Actually execute QEMU (headless via Docker) to verify `_start` execution.
- Maintain Phase Scope Lock: Do not write the kernel in C or Rust (unresolved decision). Use Assembly.

## Dependencies
- Phase 8 (LLVM Toolchain).
- Phase 9 (Docker isolation).
- Phase 13 (Limine Boot Protocol).

## Current State
Caelum exists only as documentation. There is no source code and no executable artifact.

## Problem
Without a working boot infrastructure, no further kernel subsystems (memory management, CPU initialization) can be developed or tested.

## Requirements
- The kernel must be a 64-bit ELF.
- It must export the necessary Limine requests in its `.data` section to satisfy the `ADR-0003` boot contract.
- It must print a success string to the COM1 serial port (`0x3f8`) upon executing `_start` so that QEMU can capture the output headlessly in the CI/Docker environment.
- QEMU must be executed, and the serial output must be verified.

## Architecture
Boot Architecture (x86_64).

## Alternatives
- **Kernel in C:** Requires choosing a build system for C and assumes C is the implementation language, violating Phase Scope Lock.
- **Kernel in Assembly:** Perfectly preserves language agnosticism while achieving the phase objective.

## Assumptions
- Docker is available to abstract missing host dependencies (`clang`, `qemu`).

## Unknowns
- N/A.

## Risks
- QEMU nested virtualization issues (Not a risk since we will use TCG software virtualization for this simple test).

## Security Concerns
- N/A for this minimal stub.

## Testing Strategy
- **Actual Execution:** We will build the kernel inside a Docker container, package the ISO, and execute `qemu-system-x86_64 -nographic -cdrom caelum.iso -serial stdio` to capture the serial output string "CAELUM BOOT STAGE SUCCESS".

## Expected Deliverables
- `kernel/arch/x86_64/boot.S`
- `kernel/arch/x86_64/linker.ld`
- `limine.conf`
- `Dockerfile.buildenv`
- `Makefile` (minimal)
- Executed compilation logs.
- Executed QEMU logs.
- Phase 14 Completion Report.

## Exit Criteria
- [x] Problem is understood
- [x] Requirements are defined
- [x] Alternatives were investigated
- [x] Minimal kernel source code implemented
- [x] Linker script implemented
- [x] Build environment implemented
- [x] ISO actually compiled (ACTUALLY EXECUTED AND PASSED via WSL)
- [x] QEMU execution actually performed and serial output verified (ACTUALLY EXECUTED AND PASSED via WSL)
- [x] Unresolved dependencies deferred
- [x] Scope audit performed
- [x] Exit criteria are satisfied
