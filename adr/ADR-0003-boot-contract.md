# ADR 0003: Boot Contract

**Status:** Accepted
**Date:** 2026-08-10
**Context:** Phase 13 (Boot Contract)
**Deciders:** Core Architecture

## Context
Phase 13 requires the strict definition of the contract between the firmware/bootloader and the Caelum OS kernel. Caelum must target 64-bit multi-architecture environments (x86_64, AArch64, RISC-V) per `HARDWARE_MATRIX.md`. The boot contract must define the kernel image format, entry point, memory map, command line, framebuffer, ACPI, boot modules, initramfs, random seed, and firmware information.

We must decide whether to define a custom, proprietary boot protocol or adopt an existing open standard. If an open standard is adopted, it must not mandate legacy 32-bit execution, and it must support all target architectures securely.

## Alternatives Evaluated

### 1. Multiboot / Multiboot2 (GNU)
- **Pros:** Widely used and understood.
- **Cons:** Extremely legacy-oriented. Dictates a 32-bit entry point on x86, requiring the kernel to perform the painful 32-bit to 64-bit long-mode transition. Weak support for modern aarch64 and RISC-V.

### 2. Custom UEFI Boot Protocol
- **Pros:** Total control over the data structures passed.
- **Cons:** Violates Phase 14's instruction "Do not create a custom firmware ecosystem." Forces Caelum developers to maintain complex, brittle UEFI applications across 3 distinct hardware architectures just to load an ELF file.

### 3. Limine Boot Protocol
- **Pros:** Modern, explicitly 64-bit native. Natively supports x86_64, AArch64, and RISC-V. Passes a rigorous, tagged data structure (requests/responses) containing the memory map, framebuffer, ACPI, SMBIOS, kernel command line, boot modules, and a cryptographic random seed for KASLR.
- **Cons:** Ties Caelum to a specific, albeit open-source and widely supported, protocol.

## Decision
Caelum will adopt the **Limine Boot Protocol** as its authoritative Boot Contract.

## Consequences
- **Kernel Image Format:** The kernel must be compiled as a standard 64-bit ELF executable (`Executable and Linkable Format`).
- **Entry Point:** The entry point (`_start`) will be invoked natively in 64-bit mode (Long Mode on x86_64), with paging already enabled by the bootloader.
- **Handoff Structures:** The kernel will declare Limine "requests" in its `.data` section. The bootloader will fulfill these requests, passing standardized pointers to the memory map, framebuffer, ACPI RSDP, random seed, and modules.
- **Language Agnosticism:** The Limine protocol relies purely on memory layout and ELF sections; it is fully compatible with any implementation language Caelum eventually chooses (C, Rust, Zig).
- **Phase Scope Lock Preserved:** Adopting this protocol does not mandate a monolithic or microkernel architecture, nor does it select the implementation language.

## Next Steps
The exact data structures and guarantees will be documented in `BOOT_CONTRACT.md` as the formal specification for Phase 13. Phase 14 will implement the actual execution of this contract by placing the Limine binary onto a bootable medium.
