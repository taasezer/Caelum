# PHASE-007-understanding

## Objective
Establish the source governance and engineering rules that future implementation must obey. This includes coding standards, naming conventions, dependency rules, error-handling conventions, third-party code policies, and review requirements.

## Scope
Creation of `SOURCE_GOVERNANCE.md` covering:
- General Coding Standards (Naming, Comments, API Conventions)
- C Standards and Rust Standards (without mandating which language builds the core kernel)
- Unsafe-Code Policy
- Error Handling and Logging Conventions
- Dependency and Header/Import Rules
- Third-Party and Generated Code Policies
- Review and Validation Requirements

## Dependencies
- Phase 6 (`ADR-0001-repository-architecture.md`) complete.

## Current State
The repository architecture has been formally established in `ADR-0001`, but no rules dictate how source code should be written, organized internally, or verified within those directories.

## Problem
Without strict source governance, developers may introduce implicit dependencies (e.g., `#include` leaking architecture-specific types), use unsafe idioms, or mix error-handling paradigms. This degrades portability and violates the strict architectural isolation rules established in earlier phases.

## Requirements
- Define rules that are independent of final kernel architecture (monolithic vs microkernel).
- Provide rules for both C and Rust as explicitly mandated by `PHASES.md`, treating the final implementation language decision as unresolved.
- Distinguish mechanically enforceable rules (e.g., linters) from review-enforced rules.
- Test the rules against 10 specific theoretical validation scenarios (e.g., adding a new architecture, crossing the kernel/runtime boundary).

## Architecture
N/A (Process and Governance phase).

## Alternatives
- Defer all governance until code is written (Rejected: Leads to immediate technical debt and ad-hoc conventions).

## Assumptions
- Governance rules must accommodate multi-language environments (e.g., a Rust kernel with a C runtime, or vice versa).

## Unknowns
- The final kernel implementation language.
- The specific build toolchain (which dictates the exact linter implementations).

## Risks
- **Hidden Architectural Decisions:** Mistaking a coding convention for an architecture (e.g., mandating that all errors are returned via an IPC message).
- **Over-constraining Implementation:** Defining rules so strictly that they cannot be reasonably followed or that mandate specific libraries (e.g., requiring a specific Rust logging crate).

## Security Concerns
The Unsafe-Code policy and Dependency rules directly protect the isolation guarantees in `THREAT_MODEL.md`.

## Performance Concerns
N/A

## Testing Strategy
- Theoretical simulation of 10 governance scenarios.
- Strict self-audit against Phase Scope Lock (ensure no language was prematurely locked in).

## Expected Deliverables
- `SOURCE_GOVERNANCE.md`

## Exit Criteria
- [x] Problem is understood
- [x] Requirements are defined
- [x] Alternatives were investigated
- [x] Architecture was selected (N/A)
- [x] Rejected alternatives are documented
- [x] Interfaces are defined (N/A)
- [x] Security implications are understood
- [x] Failure modes are understood
- [x] Implementation is complete where required (`SOURCE_GOVERNANCE.md` created)
- [x] Tests exist (Theoretical simulations passed)
- [x] Benchmarks exist where applicable (N/A)
- [x] Documentation exists (`SOURCE_GOVERNANCE.md`)
- [x] ADRs are recorded (N/A)
- [x] Exit criteria are satisfied
