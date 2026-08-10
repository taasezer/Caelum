# ADR 0002: Compiler and Toolchain Architecture

## 1. Context and Problem Statement

Phase 8 requires establishing the initial toolchain for the Caelum monorepo. The toolchain must support cross-compilation across x86_64, AArch64, and RISC-V from a single host, build freestanding bare-metal targets, produce deterministic and reproducible builds, and theoretically support a polyglot environment (C and Rust) as the final implementation language remains unresolved.

We must evaluate LLVM/Clang, GCC, linker technologies, debuggers, and build orchestrators without relying on familiarity or momentum.

## 2. Alternatives Considered

### 2.1 C Compiler: LLVM/Clang vs. GCC
- **GCC:** The traditional standard for OS development. Highly mature.
  - *Weakness:* Cross-compilation requires building separate toolchains for every target (e.g., `x86_64-elf-gcc`, `aarch64-elf-gcc`).
- **LLVM/Clang:** A modern compiler infrastructure.
  - *Strength:* Natively acts as a cross-compiler out of the box using the `--target=` flag. Excellent tooling (clang-tidy, sanitizers), faster compilation, and shares the same LLVM backend used by the Rust toolchain.

### 2.2 Linker: GNU ld vs. LLD
- **GNU ld:** Mature, ubiquitous.
- **LLVM LLD:** Significantly faster, deterministic by default, supports linker scripts identically to GNU ld, and acts as a universal cross-linker natively.

### 2.3 Build Orchestrator: CMake vs. Bazel vs. Meson
- **CMake + Ninja:** Industry standard. Handles C well, struggles to naturally integrate with Cargo (Rust), cannot natively enforce strict dependency visibility boundaries mechanically.
- **Bazel (or Buck2):** Hermetic, deterministic, explicitly designed for monorepos, and natively enforces topological visibility boundaries (solving the enforcement problem of ADR-0001). 
  - *Weakness:* High integration complexity and heavy host dependencies (Java).
- **Meson:** Fast, modern, good C/Rust hybrid support, but lacks strict Bazel-style visibility enforcement.

## 3. Decision

### 3.1 Compiler and Linker
We select the **LLVM Toolchain (Clang + LLD)** as the authoritative toolchain for C and assembly compilation, linking, and binary manipulation (e.g., `llvm-objcopy`).
- The Rust Toolchain (`rustc`, `cargo`) is also authorized if Rust is utilized, as it shares the LLVM backend.

### 3.2 Debugger
We select **GDB (GNU Debugger)** as the primary debugging tool for integration with QEMU, given its unparalleled maturity in bare-metal remote debugging. LLDB remains a theoretically supported alternative.

### 3.3 Deliberately Unresolved: Implementation Language
The core kernel implementation language (C vs. Rust vs. Polyglot) remains explicitly **UNRESOLVED**. Phase 8 authorizes establishing the toolchain, not the language. The LLVM toolchain supports both equally well.

### 3.4 Deliberately Unresolved: Build Orchestrator
The final build orchestrator remains **UNRESOLVED**. Bazel provides the mechanical visibility enforcement required by `ADR-0001`, but carries extreme complexity. CMake/Meson are simpler but fail to enforce structural security boundaries natively. Both paths remain viable and require future prototyping.

## 4. Rationale

- **Cross-Compilation:** LLVM's unified binary eliminates the need to manage multiple host toolchains. A single Clang installation can compile for x86_64, ARM, and RISC-V simultaneously, which is critical for Caelum's portability mandate.
- **Reproducibility:** LLD is deterministic. Clang provides reproducible build flags natively.
- **Polyglot Alignment:** Because `rustc` uses LLVM, utilizing Clang for C guarantees that both languages generate compatible LLVM IR and interact predictably with Link-Time Optimization (LTO).

## 5. Consequences

- **Positive:** Adding AArch64 or RISC-V targets requires zero changes to the host development environment (no recompiling GCC).
- **Positive:** Developers on Windows, macOS, or Linux can compile identical kernel binaries using standard LLVM distributions.
- **Negative:** Certain GCC-specific extensions historically used in OS dev (e.g., nested functions) are unsupported in Clang, enforcing stricter standards compliance.

## 6. Security and Reproducibility Strategy

- **Deterministic Outputs:** All compilations must utilize deterministic flags (e.g., disabling timestamp macros, deterministic LLD output).
- **Sanitizers:** The toolchain natively supports Undefined Behavior Sanitizer (UBSan) and Address Sanitizer (ASan), which will be utilized during QEMU system testing.
- **Host Isolation:** The compiler must be invoked in a freestanding mode (`-ffreestanding`, `-nostdlib`) to absolutely prevent host standard libraries from leaking into the kernel artifact.
