# PHASE-006-understanding

## Objective
Establish the repository architecture that allows Caelum to evolve into a monorepo ecosystem without prematurely deciding the internal kernel architecture.

## Scope
Define repository topology, component boundaries, kernel/runtime/SDK boundaries, source-tree organization, and dependency directions. Validate the structure against x86_64 and future multi-arch portability, ensuring the Kernel/Runtime separation is maintained.

## Dependencies
- Phase 1-5 (`FOUNDATION.md`, `REQUIREMENTS.md`, `NON_GOALS.md`, `THREAT_MODEL.md`, `HARDWARE_MATRIX.md`) are complete.

## Current State
The project consists of documentation files. No source code or directories have been created yet, except `docs/` and `adr/` (the latter being empty).

## Problem
Without a strict repository topology, monolithic cross-dependencies naturally form. If the kernel reaches into userspace headers, or arch-specific code mixes with generic code, the project cannot scale as a monorepo and portability dies early. 

## Requirements
- Produce a repository layout that matches subsystem boundaries.
- Separate build-source from generated-artifacts.
- Distinguish platform-independent vs architecture-specific code.
- Prevent circular dependencies (especially kernel depending on runtime).
- Perform theoretical tests on 10 specific integration scenarios to prove structural decoupledness.
- Document the decision in an ADR since defining the repo structure is the explicit architectural decision authorized by Phase 6.

## Architecture
This phase *defines* the repository architecture. It strictly *avoids* defining the kernel architecture (monolithic vs microkernel), memory management, schedulers, or languages. 

## Alternatives
- Single flat source directory (Rejected: Does not scale to monorepo).
- Multiple repositories / polyrepo (Rejected: Master context mandates monorepo).
- Domain-driven structure vs Layer-driven structure.

## Assumptions
- The structure must allow both microkernel and monolithic kernel implementations in the future, meaning drivers and filesystems need to be structurally isolated enough that they can be compiled either into the kernel or as standalone userspace binaries without moving directories.

## Unknowns
- Final implementation languages (C vs Rust vs Zig), so directories must be language-agnostic (no assumed `src/main.rs` vs `src/main.c` structures yet, just logical directories).

## Risks
- **Secret Architecture:** Naming a folder `microkernel/` or `capability/` which accidentally makes a Phase 8+ decision.
- **Premature Language Choices:** Naming a folder `crates/` implying Rust.

## Security Concerns
The structure must physically separate trusted kernel headers from untrusted userspace API headers to prevent accidental leakage of internal kernel definitions.

## Performance Concerns
N/A

## Testing Strategy
- Theoretical simulation of 10 scenarios provided in the prompt.
- Cross-checking against `REQUIREMENTS.md` and `FOUNDATION.md`.

## Expected Deliverables
- `REPOSITORY_ARCHITECTURE.md` (or directory structure creation)
- `adr/ADR-0001-repository-architecture.md`
- Phase 6 Completion Report

## Exit Criteria
- [x] Problem is understood
- [x] Requirements are defined
- [x] Alternatives were investigated
- [x] Architecture was selected (Repository Architecture)
- [x] Rejected alternatives are documented
- [x] Interfaces are defined (Dependency boundaries)
- [x] Security implications are understood (Header separation)
- [x] Failure modes are understood (Circular dependencies)
- [x] Implementation is complete where required (Directories/ADR created)
- [x] Tests exist (Theoretical simulations passed)
- [x] Benchmarks exist where applicable (N/A)
- [x] Documentation exists
- [x] ADRs are recorded (`ADR-0001-repository-architecture.md`)
- [x] Exit criteria are satisfied
