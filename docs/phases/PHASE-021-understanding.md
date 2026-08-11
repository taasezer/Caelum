# PHASE 21 — Handle / Capability Architecture (Understanding)

> **PROCESS AUDIT NOTE:** This document is a retrospective reconstruction created during a process audit. It was not created prior to the implementation of Phase 21 as required by the project workflow.

## Objective
Establish the kernel's handle abstraction and capability-based access control architecture.

## Scope
The scope encompasses creating an opaque handle representation, mapping it to a kernel-owned table, implementing access rights and capability constraints, and providing mechanisms for handle creation, duplication, and closure.

## Requirements Extracted from PHASES.md
- handle representation
- rights
- permission checking
- duplication
- inheritance
- transfer
- revocation
- namespace isolation

## Documents That Should Have Been Read
- `PHASES.md` (Phase 21)
- `ADR-0004-kernel-object-model.md`
- `ADR-0005-resource-lifetime.md`

## What the Phase Was Expected to Investigate
- The structural layout of a handle (e.g., indices vs. generation counters).
- How to prevent stale handle reuse bugs.
- Mechanisms for rights checking (capability bitmasks).
- Synchronization of the handle table during concurrent accesses by multiple CPUs.

## Decisions Actually Made
- A 32-bit handle format was selected (`[31-16] Generation`, `[15-0] Index`).
- Implemented a globally locked, statically allocated handle table (`handle_table[MAX_HANDLES]`) due to the lack of a dynamic allocator.
- Integrated heavily with `kobject_try_retain` during handle lookup to prevent race conditions with object destruction.
- Defined bitmask rights (`HANDLE_RIGHT_READ`, `HANDLE_RIGHT_WRITE`, etc.) and restricted-right duplication.

## Decisions That Should Have Remained Unresolved
- Per-process handle tables (as processes do not exist yet). The implementation utilized a single global table as a stand-in for the eventual process-local tables.
- Complex userspace isolation boundaries.

## Files Expected/Actually Changed
- `kernel/include/handle.h` (Created)
- `kernel/core/handle.c` (Created)
- `adr/ADR-0006-handle-capability-architecture.md` (Created)
- `kernel/core/handle_test.c` (Created temporarily)

## Testing Requirements
- Concurrency testing proving that handles can be created, duplicated, closed, and looked up simultaneously across multiple CPUs without corrupting the table or reference counts.
- Verification that closed handles (and re-used slots) successfully reject stale handle lookups due to generation mismatches.
- Verification that rights cannot be escalated during duplication.

## Exit Criteria
- Handle representation and rights model established.
- Permission checking implemented.
- Robust generation-based anti-stale-handle mechanism implemented.
- ADR recorded.
- Temporary test harness successfully proves implementation logic.

## Scope Restrictions
- Do not implement process isolation (rely on a global table prototype).

## Scope-Lock Considerations
- 32-bit opaque handles will define the userspace ABI for interaction with all kernel objects.

## Architectural Decisions / ADRs Associated with the Phase
- `ADR-0006-handle-capability-architecture.md`

## Retrospective Discrepancies
- The formal `PHASE-021-understanding.md` document was entirely skipped, violating the project workflow.
- Initial test implementations contained a logical flaw (`HANDLE_RIGHT_CLOSE` missing from duplicated handles) leading to reference leaks. This was discovered and fixed during the subsequent Process Audit, and the tests were verified and then deleted.
