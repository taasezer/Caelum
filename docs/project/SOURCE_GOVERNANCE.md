# Source Governance

This document establishes the engineering rules and source governance policies for the Caelum platform. These rules enforce structural isolation, portability, and readability without prematurely prescribing the underlying kernel architecture or forcing a final implementation language choice.

## 1. General Coding Standards & Conventions

### Naming Conventions
- **Rule [GOV-NAM-01]:** Identifiers must be highly descriptive and follow a unified case convention per language (e.g., `snake_case` for variables/functions, `PascalCase` for types). Subsystem prefixes (e.g., `vfs_`, `sched_`) must be used for all globally visible symbols in non-namespaced languages.
- **Enforcement:** Mechanically Enforceable (via linters).

### Comments and Documentation
- **Rule [GOV-DOC-01]:** Every public API exported across a subsystem boundary must include doc-comments explaining its purpose, parameters, return values, ownership transfer, and explicit failure modes.
- **Enforcement:** Mechanically Enforceable (via doc-generation coverage tools) and Review-Enforced (for quality).
- **Rule [GOV-DOC-02]:** Comments must explain *why* something is done, not *what* the code does. "What" must be self-evident from variable and function names.
- **Enforcement:** Review-Enforced.

### Error Handling
- **Rule [GOV-ERR-01]:** Error handling must be explicit. Functions that can fail must return a dedicated error type or code. Exceptions (unwinding) are strictly forbidden in kernel and low-level subsystem code.
- **Enforcement:** Mechanically Enforceable (compiler flags/linters).

### Logging
- **Rule [GOV-LOG-01]:** Logging must be leveled (Trace, Debug, Info, Warn, Error). The logging mechanism must avoid dynamic memory allocation within the core logging function to prevent recursive failures during OOM conditions.
- **Enforcement:** Review-Enforced and Theoretically Validated.

### Ownership and Lifetimes
- **Rule [GOV-OWN-01]:** The ownership of any dynamically allocated memory or hardware resource must be explicitly documented at API boundaries. For languages without borrow checkers (e.g., C), ownership transfer must be denoted via naming conventions (e.g., `take_`, `alloc_`, `free_`).
- **Enforcement:** Review-Enforced (C) / Mechanically Enforceable (Rust).

## 2. Language-Specific Standards

The final implementation languages remain officially unresolved. However, if C or Rust are utilized, the following strict standards apply.

### C Standards
- **Rule [GOV-C-01]:** C code must conform to the C11 standard (or newer, pending toolchain decisions in Phase 8). Variable-Length Arrays (VLAs) are strictly forbidden.
- **Enforcement:** Mechanically Enforceable (`-std=c11`, `-Wvla`).
- **Rule [GOV-C-02]:** Strict typing and warnings must be treated as errors (`-Wall -Wextra -Werror` equivalents). Implicit conversions that lose precision are forbidden.
- **Enforcement:** Mechanically Enforceable.

### Rust Standards
- **Rule [GOV-RUST-01]:** Rust code must compile on the stable channel unless a specific nightly feature is explicitly authorized via an ADR.
- **Enforcement:** Mechanically Enforceable (CI configuration).
- **Unsafe-Code Policy [GOV-RUST-02]:** `unsafe` blocks are forbidden unless mathematically required for hardware interaction or FFI. Every `unsafe` block must be immediately preceded by a `// SAFETY:` comment explicitly proving why the invariant holds.
- **Enforcement:** Mechanically Enforceable (linter rules for undocumented unsafe) and Review-Enforced.

## 3. Dependency and Import Rules

### Include/Import Rules
- **Rule [GOV-DEP-01]:** A source file may only include/import headers/modules from its own subsystem, explicitly permitted foundational utilities, or the public `sdk/` interface.
- **Enforcement:** Mechanically Enforceable (build system visibility rules).
- **Rule [GOV-DEP-02]:** Userspace and Runtime components are strictly forbidden from including headers from `kernel/include/` or any other internal kernel directory.
- **Enforcement:** Mechanically Enforceable.

### Architecture-Specific Code Leakage
- **Rule [GOV-ARC-01]:** Generic code (`kernel/generic/` or subsystem equivalents) is strictly forbidden from importing architecture-specific files (e.g., `x86_64.h`) or using inline assembly directly. All architecture-specific logic must be hidden behind an abstract interface defined by the generic code.
- **Enforcement:** Mechanically Enforceable (CI cross-compilation tests: generic code must successfully build for a dummy or alternative architecture).

### Third-Party Code Policy
- **Rule [GOV-3RD-01]:** Third-party code (external dependencies) is strictly forbidden in the core `kernel/` without an explicit ADR justifying its inclusion and auditing its security. If approved, it must be explicitly vendored into `third_party/`.
- **Enforcement:** Review-Enforced and Mechanically Enforceable (build system isolation).

### Generated Code Policy
- **Rule [GOV-GEN-01]:** Generated code (e.g., from IDL compilers) must not be committed to source control. It must be generated into the `build/` directory during compilation and treated as transient.
- **Enforcement:** Review-Enforced.

## 4. Review and Validation Requirements

### Source Modifications
- **Rule [GOV-REV-01]:** All source changes require automated CI validation passing all linters, formatter checks, and unit tests prior to human review.
- **Enforcement:** Mechanically Enforceable (CI pipeline).
- **Rule [GOV-REV-02]:** Changes to security boundaries (e.g., the `sdk/` public interface, authorization logic, or memory mapping) require mandatory review by at least two independent architects.
- **Enforcement:** Review-Enforced (repository branch protection rules).

### Testing Requirements
- **Rule [GOV-TST-01]:** Every new module or subsystem must include isolated unit tests. Bug fixes must include a regression test proving the bug existed and is now resolved.
- **Enforcement:** Review-Enforced.

## 5. Deliberately Unresolved Governance

- **Specific Linters/Formatters:** The exact tools (e.g., `clang-format`, `rustfmt`, `clippy`) remain unresolved until the toolchain is established in Phase 8.
- **Interface Model:** Conventions for defining cross-boundary interfaces (e.g., trait objects, vtables, IPC stubs) remain unresolved until the kernel architecture (monolithic vs microkernel) is decided.
