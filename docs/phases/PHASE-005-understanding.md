# PHASE-005-understanding

## Objective
Establish a rigorous hardware capability matrix identifying what Caelum's future architecture can rely upon, what it cannot rely upon, and what differs between candidate hardware platforms (x86_64, AArch64, RISC-V). This phase focuses strictly on hardware analysis, avoiding any premature kernel architecture selection.

## Scope
Creation of `HARDWARE_MATRIX.md`, performing cross-architecture analysis across:
- CPU / Privilege Models
- Memory Management
- Interrupts / Timers
- Security Hardware
- Virtualization
- Boot Environment
- Device / Bus Models
- Embedded Constraints

## Dependencies
- Phase 1 (`FOUNDATION.md`) complete.
- Phase 2 (`REQUIREMENTS.md`) complete.
- Phase 3 (`NON_GOALS.md`) complete.
- Phase 4 (`THREAT_MODEL.md`) complete.

## Current State
Phases 1-4 established abstract requirements and isolation boundaries. `PHASES.md` Phase 5 proposes x86_64 + UEFI + QEMU as an initial target. However, Caelum aims to be portable across scales (embedded to server), requiring a clear hardware capability map before locking into an architecture.

## Problem
Without mapping hardware realities (e.g., non-uniform TLB behavior, optional MMUs in embedded RISC-V, varying interrupt controllers), the kernel architecture might make false assumptions (e.g., assuming APIC exists everywhere) that cripple portability.

## Requirements
Produce `HARDWARE_MATRIX.md` that:
- Explicitly documents architectural guarantees vs. optional capabilities.
- Evaluates x86_64 + UEFI + QEMU as an initial target.
- Identifies missing or differing hardware concepts.
- Classifies each capability (Common, Arch-Specific, Optional, Required, Emulation-Friendly, Difficult-to-Emulate).
- Documents portability hazards.
- Strictly avoids designing the kernel or language abstractions.

## Architecture
N/A (Hardware documentation phase).

## Alternatives
- Design the x86_64 bootloader immediately (Rejected: Violates "Architecture before code" and Phase Scope Lock).

## Assumptions
- Hardware specifications analyzed reflect modern (64-bit) baselines except where embedded constraints are considered.

## Unknowns
- Exactly which embedded SoCs will eventually be targeted.

## Risks
- **Secret Architecture:** Accidentally designing the scheduler or memory manager in an attempt to abstract the hardware differences.
- **Hallucinated Capabilities:** Assuming a feature is universal when it is implementation-specific.

## Security Concerns
Accurately mapping hardware isolation primitives (like IOMMU and privilege rings) is critical, as the Threat Model (Phase 4) depends entirely on these mechanisms for enforcement.

## Performance Concerns
Understanding memory coherence and atomic instruction differences is essential for scalable performance (`REQ-OPS-SVR`).

## Testing Strategy
- Consistency audit of `HARDWARE_MATRIX.md`.
- Check against Phase 5 constraints (ensure no kernel design occurred).
- Verify x86_64/UEFI is treated as a PROPOSED INITIAL TARGET, not a permanent architectural mandate.

## Expected Deliverables
- `HARDWARE_MATRIX.md`

## Exit Criteria
- [x] Problem is understood
- [x] Requirements are defined
- [x] Alternatives were investigated
- [x] Architecture was selected (N/A)
- [x] Rejected alternatives are documented
- [x] Interfaces are defined (N/A)
- [x] Security implications are understood
- [x] Failure modes are understood
- [x] Implementation is complete where required (`HARDWARE_MATRIX.md` created)
- [x] Tests exist (Audit completed)
- [x] Benchmarks exist where applicable (N/A)
- [x] Documentation exists (`HARDWARE_MATRIX.md`)
- [x] ADRs are recorded (N/A)
- [x] Exit criteria are satisfied
