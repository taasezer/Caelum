# Caelum Architecture

This document serves as the top-level index for the architectural constraints, boundaries, and models governing the Caelum platform.

## 1. Resolved Architectural Decisions

The following architectural aspects have been formally resolved and must be strictly obeyed by all implementations.

### 1.1 Repository Architecture
Caelum utilizes a **Subsystem-Driven Monorepo**.
- **Reference:** [`ADR-0001-repository-architecture.md`](adr/ADR-0001-repository-architecture.md)
- **Constraint:** The repository is partitioned by logical subsystem (e.g., `kernel/`, `drivers/`, `fs/`). The `kernel/` is structurally forbidden from depending on userspace or runtime code. All interactions across the kernel/userspace boundary must go through the `sdk/` interface definitions.

### 1.2 Toolchain Architecture
Caelum relies on the **LLVM Toolchain** for native cross-compilation and deterministic output.
- **Reference:** [`ADR-0002-compiler-and-toolchain.md`](adr/ADR-0002-compiler-and-toolchain.md)
- **Constraint:** All builds must utilize Clang (for C) or rustc (with LLVM backend), linked via LLD. GCC is explicitly rejected as the primary cross-compiler.

## 2. Fundamental Constraints

Caelum's design is constrained by foundational requirements established prior to source implementation:

- **Threat Model:** Caelum assumes a hostile execution environment where hardware DMA attacks (requiring IOMMU) and unprivileged code exploits are primary threats. See [`THREAT_MODEL.md`](THREAT_MODEL.md).
- **Hardware Capability:** Caelum is designed for 64-bit architectures with an MMU and a minimum of 2 privilege rings. MMU-less systems are structurally unsupported. Initial targets include x86_64, AArch64, and RISC-V. See [`HARDWARE_MATRIX.md`](HARDWARE_MATRIX.md).

## 3. Deliberately Unresolved Architecture

To preserve Phase Scope Lock, the following critical architectural decisions remain explicitly **UNRESOLVED** at this stage of the project. Developers must not design subsystems that secretly force one of these outcomes.

### 3.1 Kernel Architecture
- **Status:** Unresolved (Pending Phase 19+).
- **Description:** Caelum has not yet decided whether the core kernel will be monolithic, a microkernel, or a hybrid. Subsystems in `drivers/` and `fs/` must be structured so they can eventually be linked directly into the kernel or executed as isolated userspace servers.

### 3.2 Implementation Language
- **Status:** Unresolved.
- **Description:** The choice between C, Rust, Zig, or a Polyglot kernel is pending. Strict source governance rules ([`SOURCE_GOVERNANCE.md`](SOURCE_GOVERNANCE.md)) have been established for candidate languages.

### 3.3 Boot Architecture and ABI
- **Status:** Unresolved.
- **Description:** The exact syscall ABI, bootloader handoff protocol, and process execution model will be defined in subsequent phases.
