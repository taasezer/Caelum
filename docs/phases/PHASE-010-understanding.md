# PHASE-010-understanding

## Objective
Design and implement the `caelum` Developer CLI prototype. The CLI must unify developer operations (`build`, `run`, `test`, `debug`, `clean`, `format`, `lint`, `benchmark`, `package`, `doctor`) and act as an abstraction layer over the underlying toolchain, which is not yet fully realized (e.g., Build Orchestrator is pending).

## Scope
- Define the arguments and help interface for the 10 mandated commands.
- Implement a functional executable prototype of the CLI.
- Ensure the CLI can be invoked natively.
- Maintain strict architectural independence: The CLI must not assume C or Rust is the final language, nor assume Bazel or CMake is the final build orchestrator.

## Dependencies
- Phase 8 (Toolchain defined as LLVM/GDB).
- Phase 9 (Build Environment mandates container isolation, so the CLI should theoretically abstract calling the container).
- `ADR-0001` (Repository structure: CLI belongs in `tools/`).

## Current State
Developers currently have no unified way to invoke tools. Invoking compiler flags manually (e.g., `-ffile-prefix-map`) as mandated by Phase 9 is error-prone and degrades the developer experience.

## Problem
Without a unified CLI, developer environments fragment. Toolchain abstractions bleed into documentation instead of being executable guarantees.

## Requirements
- The CLI prototype must actually execute and print structured help/output for the mandated commands.
- The CLI must be implemented in a host-portable language (e.g., Python) because the target implementation language is unresolved.
- The CLI implementation must explicitly defer to "Not Yet Implemented" internally for commands that depend on unresolved decisions (like `caelum build` relying on a build orchestrator).
- **Execution required:** I must actually run the CLI and capture its output to prove it exists.

## Architecture
Host-Tooling Architecture. Does not affect Target Kernel Architecture.

## Alternatives
- Shell scripts (Rejected: Poor cross-platform support for Windows developers).
- Rust/C compiled binary (Rejected: High bootstrap friction before the primary build orchestrator is selected, risks locking in the implementation language prematurely).
- Python (Accepted: Ubiquitous for cross-platform host tooling, standard library `argparse` is sufficient for a robust prototype).

## Assumptions
- Python 3 is available in the host environment (standard for modern OS development environments).

## Unknowns
- How the CLI will ultimately interface with the isolated build container (Phase 9). The prototype will simulate this.

## Risks
- Hardcoding `make` or `cargo` into the `caelum build` command, prematurely resolving the Phase 8 Build Orchestrator decision.

## Security Concerns
The CLI must eventually execute isolated environments without requiring `sudo` where possible, protecting the host system from malicious build scripts (supply chain).

## Testing Strategy
- **Actual Execution:** Execute `python tools/caelum.py --help` and specific subcommands to prove the prototype functions.
- **Theoretical Validation:** Discuss how `caelum build` will eventually orchestrate the OCI container defined in Phase 9.

## Expected Deliverables
- `tools/caelum.py` (CLI Implementation)
- Executed terminal commands showing CLI usage
- Phase 10 Completion Report

## Exit Criteria
- [x] Problem is understood
- [x] Requirements are defined
- [x] Alternatives were investigated
- [x] CLI Prototype designed
- [x] CLI Prototype implemented (`tools/caelum.py`)
- [x] CLI Prototype actually executed and verified
- [x] Unresolved dependencies (e.g., Build Orchestrator) are safely deferred
- [x] Implementation is complete
- [x] Scope audit performed
- [x] Documentation updated
- [x] Exit criteria are satisfied
