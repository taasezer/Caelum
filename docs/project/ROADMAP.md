# Caelum Roadmap

Caelum's development follows a strictly phased methodology (defined completely in [`PHASES.md`](PHASES.md)). This roadmap summarizes the high-level trajectory of the project.

## Part I: System Definition (Completed)
- **Phases 1-4:** Established the core foundation, system requirements, strict non-goals, and the security threat model.
- **Phase 5:** Mapped the hardware capability matrix across x86_64, AArch64, and RISC-V.

## Part II: Development Infrastructure (Completed)
- **Phase 6:** Defined the Subsystem-Driven Monorepo architecture (`ADR-0001`).
- **Phases 7-9:** Established strict source governance, the LLVM compiler toolchain (`ADR-0002`), and the reproducible build environment constraints.
- **Phases 10-12:** Prototyped the Developer CLI (`tools/caelum.py`), defined the CI/CD pipeline constraints, and formalized this documentation infrastructure.

## Part III: Boot and Machine Initialization (Pending)
- **Phases 13-14:** Define the Boot Contract between firmware (e.g., UEFI) and the kernel, and the exact memory layout immediately after handoff.
- **Phases 15-16:** Bootloader architecture selection and initialization of a pristine environment (zeroing BSS, setting up minimal stacks).
- **Phases 17-18:** Hardware discovery (ACPI, Device Tree) and Symmetric Multiprocessing (SMP) bootstrap.

## Part IV: Core Kernel Model (Pending)
- **Phases 19-20:** Select the ultimate Kernel Architecture (Monolithic vs Microkernel vs Hybrid) and the core Kernel Object Model.
- **Phases 21-22:** Define the Memory Architecture (virtual/physical management) and the Scheduling Architecture.
- **Phases 23-24:** Define the Inter-Process Communication (IPC) model and the Syscall ABI.

## Part V: Kernel Implementation (Pending)
- **Phases 25+:** The actual writing of the core kernel code, executing the architectures defined in Part IV.

## Part VI+: Drivers, Userspace, and Ecosystem (Future)
- Development of the Virtual File System (VFS), network stacks, hardware drivers, `libc` ports, and the userspace application runtime.

*Note: This roadmap is a high-level summary. The authoritative sequence is governed exclusively by `PHASES.md`.*
