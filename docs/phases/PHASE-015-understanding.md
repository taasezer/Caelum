# PHASE-015-understanding

## Objective
Implement early CPU initialization for the Caelum OS. This phase builds upon the Phase 14 boot path by properly initializing the CPU state in x86_64 before any complex kernel subsystems (memory, ACPI, threading) are brought online. 

## Scope
- Implement a 64-bit Global Descriptor Table (GDT) and load it (`lgdt`).
- Implement an Interrupt Descriptor Table (IDT) and load it (`lidt`).
- Implement basic Exception Handling (CPU faults).
- Configure essential Control Registers (CR0, CR4, EFER).
- Implement CPU feature discovery (`cpuid`).
- Implement basic CPU-local state placeholders (e.g., GS/FS base).
- **Phase Scope Lock:** Do not implement memory management (Phase 16). Do not implement APIC/hardware discovery (Phase 17). Do not pick a final kernel implementation language (continue using Assembly to remain language-agnostic for early CPU stubs, or explicitly isolate any C code as a temporary bootstrap).

## Dependencies
- Phase 14 (Verified Boot Path).
- `HARDWARE_MATRIX.md` (x86_64 target for now).

## Current State
The Phase 14 kernel executes `_start`, prints a success string to the serial port, and halts. It relies entirely on the state provided by the Limine bootloader (which provides a valid GDT/IDT temporarily, but the OS must construct its own per standard OS design).

## Problem
Without an OS-controlled GDT and IDT, the kernel cannot handle exceptions (like page faults) or set up privilege rings for userspace. Without CPU feature discovery, the kernel cannot know if features like NX (No-Execute) or 1GB pages are available.

## Requirements
- The GDT must contain at least: Null, Kernel Code, Kernel Data, User Code, User Data, and a TSS descriptor placeholder.
- The IDT must contain entries for the first 32 hardware exceptions.
- The exception handler must print a diagnostic message to COM1 (`0x3f8`) and halt.
- CPU feature discovery must query basic features (e.g., APIC, PSE, NX) and store them in memory.
- The implementation must compile cleanly using the Phase 14 WSL `build.sh` script.

## Architecture
- `kernel/arch/x86_64/gdt.S`
- `kernel/arch/x86_64/idt.S`
- `kernel/arch/x86_64/cpu.S`
- `kernel/arch/x86_64/boot.S` (updated to call these).

## Testing Strategy
- Compile the kernel and ISO via WSL.
- Run QEMU.
- To verify the IDT, intentionally trigger an exception (e.g., `int $0x03` or divide by zero) in `_start` after initialization.
- Capture the serial output to verify that the exception handler caught the trap and printed the expected string (e.g., "EXCEPTION").

## Exit Criteria
- [x] Problem is understood
- [x] Requirements are defined
- [x] GDT implemented and loaded
- [x] IDT implemented and loaded
- [x] Exception handlers implemented
- [x] Control registers configured
- [x] CPU feature discovery implemented
- [x] QEMU verification executed (IDT exception catch tested)
- [x] Phase Scope Lock maintained
- [x] Exit criteria satisfied
