# PHASE-009-understanding

## Objective
Establish the rules and mechanisms for the Caelum Reproducible Build Environment. This phase guarantees that building a specific Git commit yields bit-for-bit identical artifacts regardless of the host machine, developer, or time of compilation.

## Scope
Define strategies and mechanisms for:
- Pinned toolchain versions (LLVM/rustc)
- Dependency versions (vendoring/hashes)
- Deterministic builds (compiler flags, stripping metadata)
- Build metadata (version injection)
- Artifact hashes (SHA256 generation)
- Source provenance (SBoM)
- Build isolation (containers/environments)

## Dependencies
- Phase 8 (`ADR-0002-compiler-and-toolchain.md` and `TOOLCHAIN_ARCHITECTURE.md`) established LLVM as the core toolchain.

## Current State
The compiler is selected, but if two developers run `clang` on different machines, differences in host paths, system timestamps, and minor LLVM versions will result in different binaries, breaking supply-chain security (`THREAT_MODEL.md`).

## Problem
A lack of determinism prevents cryptographic verification of build artifacts. If the build relies on implicit host state, `caelum` cannot guarantee that a provided boot image matches the audited source code.

## Requirements
- Pin specific toolchain versions without tightly coupling to an unresolved Build Orchestrator (Bazel/CMake).
- Document the exact compiler flags required for determinism in LLVM.
- Define a strict containerization or environment isolation strategy (e.g., Docker, Nix) for the official build environment.
- Explicitly distinguish between *Theoretical Validation*, *Documented Capability*, and *Actual Execution/Testing*.

## Architecture
Build Environment Architecture (Host-side). No kernel architecture decisions are made.

## Alternatives
- Rely on host-installed LLVM (Rejected: Versions mismatch).
- Docker/Podman container (Viable).
- Nix Shell / Flakes (Viable).

## Assumptions
- The official CI/CD pipeline and release artifacts will be built in the isolated environment, even if developers use local toolchains for fast iteration.

## Unknowns
- The final Build Orchestrator (deferred from Phase 8), meaning dependency resolution mechanics (e.g., Cargo.lock vs Bazel WORKSPACE) must remain abstracted.

## Risks
- **Premature Orchestrator Choice:** Forcing a specific dependency tool before the orchestrator is selected.

## Security Concerns
Reproducibility is the foundation of supply chain security. Without it, compromised build servers can inject backdoors that are undetectable by source auditing.

## Performance Concerns
Nix or Docker introduces initial setup overhead for developers but guarantees exact environment replication.

## Testing Strategy
- **Theoretical Validation:** Evaluate whether the defined compiler flags strip all host entropy.
- **Documented Capability:** LLVM's determinism features.
- **Actual Execution/Testing:** No code compilation can be executed yet, as no source code exists (Phase Scope Lock). All validation is strictly theoretical or relies on documented toolchain capabilities.

## Expected Deliverables
- `REPRODUCIBILITY.md`
- Updates to Phase 9 Completion Report

## Exit Criteria
- [x] Problem is understood
- [x] Requirements are defined
- [x] Alternatives were investigated
- [x] Reproducibility mechanisms defined
- [x] Interfaces are defined (N/A)
- [x] Security implications are understood
- [x] Failure modes are understood
- [x] Implementation is complete (`REPRODUCIBILITY.md` created)
- [x] Tests exist (Validation constraints noted)
- [x] Documentation exists
- [x] Exit criteria are satisfied
