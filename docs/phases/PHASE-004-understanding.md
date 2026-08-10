# PHASE-004-understanding

## Objective
Define Caelum's security threat model, security boundaries, assets, adversaries, trust relationships, attack surfaces, failure assumptions, and security properties. The goal is to establish a rigorous security foundation without prematurely selecting the architectural mechanisms used to satisfy these properties.

## Scope
Creation of `THREAT_MODEL.md`, covering:
- Assets
- Adversaries
- Trust Boundaries
- Attack Surfaces
- Threats
- Security Properties
- Failure Model
- Security Assumptions

## Dependencies
- Phase 1 (`FOUNDATION.md`) complete.
- Phase 2 (`REQUIREMENTS.md`) complete.
- Phase 3 (`NON_GOALS.md`) complete.

## Current State
Phases 1-3 are fully verified. No formal threat model exists, though the `REQUIREMENTS.md` sets an abstract mandate for "least privilege" and isolation.

## Problem
Building a kernel without a threat model leads to ad-hoc security where defenses are bolted on reactively. Defining the threat model ensures that isolation and authorization primitives are designed mathematically to counter specific, documented adversary classes.

## Requirements
Produce `THREAT_MODEL.md` that:
- Explicitly separates Security Properties from implementation Mechanisms.
- Systematically lists adversaries, assets, and attack surfaces.
- Documents concrete threat scenarios with preconditions and required security properties.
- Strictly avoids mandating specific architectures (capabilities, microkernels, etc.).

## Architecture
N/A (Documentation phase).

## Alternatives
- Assume a standard POSIX threat model (Rejected: Violates foundational rules to rethink from first principles; POSIX assumes ambient authority).

## Assumptions
- The threat model covers local execution, unprivileged code execution, and hardware interaction, but defers distributed network trust models per Phase 3 Non-Goals.

## Unknowns
- Exactly which hardware mitigations (like IOMMU features) will be leveraged, as hardware targets are deferred to Phase 5.

## Risks
- **Hidden Architectural Decisions:** Mistaking a mechanism (e.g., "Use a capability token") for a property (e.g., "An untrusted component must not access unauthorized resources").
- **Over-expansion:** Trying to solve cloud-scale multi-tenant zero-day threats before the local execution boundaries are formally established.

## Security Concerns
The primary concern is failing to correctly identify a trust boundary, which would leave a structural flaw in the future architecture.

## Performance Concerns
N/A

## Testing Strategy
- Architectural Independence Audit (ensure no microkernel/capability/lock algorithms are prescribed).
- Requirements Consistency Audit (ensure alignment with `REQUIREMENTS.md`).
- Phase Scope Audit.

## Expected Deliverables
- `THREAT_MODEL.md`

## Exit Criteria
- [x] Problem is understood
- [x] Requirements are defined
- [x] Alternatives were investigated
- [x] Architecture was selected (N/A)
- [x] Rejected alternatives are documented
- [x] Interfaces are defined (N/A)
- [x] Security implications are understood
- [x] Failure modes are understood
- [x] Implementation is complete where required (`THREAT_MODEL.md` created)
- [x] Tests exist (Audit completed)
- [x] Benchmarks exist where applicable (N/A)
- [x] Documentation exists (`THREAT_MODEL.md`)
- [x] ADRs are recorded (N/A)
- [x] Exit criteria are satisfied
