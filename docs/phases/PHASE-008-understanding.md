# PHASE-008-understanding

## Objective
Establish the initial compiler and toolchain architecture for Caelum. This phase focuses on realistically evaluating LLVM/Clang, GCC, Rust Toolchain, linkers, debuggers, and build orchestrators against Caelum's actual requirements (cross-compilation, reproducibility, freestanding environments, multi-architecture support).

## Scope
Investigation and decision (where authorized) on:
- C Compiler (Clang vs GCC)
- Linker (LLD vs GNU ld vs Mold)
- Assembler (LLVM vs GNU)
- Debugger (LLDB vs GDB)
- Build Orchestrator (Make, CMake, Bazel, Cargo, Meson)
- Cross-compilation strategy
- Linker script expectations
- Debug information formatting (DWARF)

## Dependencies
- Phases 1-7 complete. 
- Specifically `HARDWARE_MATRIX.md` (x86_64 initial target, AArch64/RISC-V future targets).
- `ADR-0001-repository-architecture.md` (subsystem-driven monorepo).

## Current State
Governance rules exist for C and Rust, but no actual toolchain is selected. The repository architecture is defined, requiring a build system capable of handling complex dependencies across isolated subsystem boundaries.

## Problem
Without a standardized, heavily vetted toolchain, cross-compilation becomes brittle, linking behaves differently across architectures, and builds are not reproducible. A poor build orchestrator choice will collapse the subsystem-driven monorepo by failing to isolate dependencies correctly.

## Requirements
- Support freestanding environments (no standard library).
- Support seamless cross-compilation to x86_64, AArch64, and RISC-V from any host.
- Provide deterministic and reproducible builds.
- Support deep integration with QEMU and GDB/LLDB.
- Abstract subsystem dependencies rigorously.
- Produce `TOOLCHAIN_ARCHITECTURE.md` and an ADR if an actual architectural toolchain decision is made.

## Architecture
This phase selects the tools to build the architecture, not the kernel architecture itself. It explicitly evaluates the capabilities of the build/compilation tools.

## Alternatives
- GNU Toolchain (GCC, binutils, ld)
- LLVM Toolchain (Clang, LLD, llvm-objcopy)
- Rust Toolchain (rustc, cargo)
- Build Orchestrators: CMake vs Bazel vs Meson vs Make vs Cargo (for Rust-only).

## Assumptions
- Implementation language is NOT fully resolved to a single language; therefore, the toolchain must support the possibility of C, Rust, or a polyglot kernel/userspace split, as established in Phase 7.

## Unknowns
- Exactly which subsystems will be C and which will be Rust (deferred to kernel architecture/implementation phases).

## Risks
- **Premature Language Lock-in:** Deciding the entire kernel is Rust just because Cargo is an easy build tool.
- **Vendor Lock-in:** Tying the OS to a proprietary or rapidly changing, unstable build tool.
- **Build System Complexity:** Selecting Bazel might be overkill initially, while Make might fail to enforce `ADR-0001` dependency boundaries.

## Security Concerns
The toolchain must support modern security mitigations (e.g., `-fstack-protector`, ASLR-friendly PIE, sanitizers) and provide deterministic outputs to prevent supply-chain attacks (matching `THREAT_MODEL.md`).

## Performance Concerns
Build times (incremental builds) are critical for developer velocity. LTO (Link-Time Optimization) is critical for final kernel/userspace performance.

## Testing Strategy
Theoretical simulation of 18 specific build/toolchain scenarios to ensure the selected toolchain supports Caelum's multi-arch, multi-subsystem monorepo structure.

## Expected Deliverables
- `TOOLCHAIN_ARCHITECTURE.md`
- `adr/ADR-0002-compiler-and-toolchain.md` (if decisions are made)

## Exit Criteria
- [x] Problem is understood
- [x] Requirements are defined
- [x] Alternatives were investigated
- [x] Toolchain Architecture was selected
- [x] Rejected alternatives are documented
- [x] Interfaces are defined (Toolchain boundaries)
- [x] Security implications are understood (Supply chain / Reproducibility)
- [x] Failure modes are understood (Host dependency failures)
- [x] Implementation is complete where required (`TOOLCHAIN_ARCHITECTURE.md`, `ADR-0002`)
- [x] Tests exist (18 Theoretical simulations passed)
- [x] Documentation exists
- [x] ADRs are recorded
- [x] Exit criteria are satisfied
