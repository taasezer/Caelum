# PHASE-003-understanding

## Objective
Explicitly define what Caelum will NOT attempt to provide, implement, guarantee, or optimize within the relevant scope. These non-goals act as deliberate scope boundaries to prevent scope creep without prescribing architectural decisions.

## Scope
Creation of `NON_GOALS.md` to establish negative boundaries for the project. The document will categorize non-goals into permanent non-goals, early-era non-goals, deferred capabilities, research topics, unsupported environments, and explicitly rejected directions.

## Dependencies
- Phase 1 (`FOUNDATION.md`) complete.
- Phase 2 (`REQUIREMENTS.md`) complete.

## Current State
Phase 1 and Phase 2 are complete. Preliminary non-goals were temporarily housed in `FOUNDATION.md` or mistakenly in `REQUIREMENTS.md` (and subsequently removed during audit). A formal, centralized non-goals document does not exist.

## Problem
Without explicit non-goals, developers and architects may invest time in features that are not meant for the core kernel, or may prematurely optimize for use cases that are deferred to later eras, causing architectural bloat and delayed implementation.

## Requirements
Produce `NON_GOALS.md` that:
- Explains why each item is outside scope.
- Identifies what requirement or project principle it protects.
- Identifies the future system boundary it preserves.
- Distinguishes the temporal classification of the non-goal (e.g., permanent vs. deferred).
- strictly avoids prescribing an architectural implementation.

## Architecture
N/A (Documentation phase).

## Alternatives
- Leave non-goals implicit (Rejected: Implicit non-goals lead to scope creep and architectural assumptions).

## Assumptions
- Non-goals are dynamic and must be revisited periodically as the platform evolves into later eras.

## Unknowns
- The exact era at which "early-era" or "deferred" capabilities will become active goals.

## Risks
- **Secret Architecture:** Formatting a non-goal in a way that secretly prescribes an architecture (e.g., "Caelum will not do X natively, it will use Y").
- **Over-restriction:** Making something a permanent non-goal that might be necessary for standard general-purpose computing later.

## Security Concerns
Clearly defining non-goals helps limit the attack surface by ensuring unnecessary features are not prematurely merged into the kernel.

## Performance Concerns
N/A

## Testing Strategy
- Consistency audit of `NON_GOALS.md`.
- Check against `FOUNDATION.md` and `REQUIREMENTS.md` for contradictions or hidden architectural prescriptions.

## Expected Deliverables
- `NON_GOALS.md`

## Exit Criteria
- [x] Problem is understood
- [x] Requirements are defined
- [x] Alternatives were investigated
- [x] Architecture was selected (N/A)
- [x] Rejected alternatives are documented
- [x] Interfaces are defined (N/A)
- [x] Security implications are understood
- [x] Failure modes are understood (N/A)
- [x] Implementation is complete where required (`NON_GOALS.md` created)
- [x] Tests exist (Audit completed)
- [x] Benchmarks exist where applicable (N/A)
- [x] Documentation exists (`NON_GOALS.md`)
- [x] ADRs are recorded (N/A)
- [x] Exit criteria are satisfied
