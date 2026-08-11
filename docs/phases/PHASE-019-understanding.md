# PHASE 19 — Kernel Object Model (Understanding)

> **PROCESS AUDIT NOTE:** This document is a retrospective reconstruction created during a process audit. It was not created prior to the implementation of Phase 19 as required by the project workflow.

## Objective
Determine and establish the foundational kernel object model (what a kernel resource is).

## Scope
The scope includes investigating implementation languages, defining the core kernel object (`kobject`), establishing opaque handle boundaries, and resolving fundamental architectural decisions regarding how resources (processes, threads, files, etc.) will be represented.

## Requirements Extracted from PHASES.md
- Determine what a kernel resource is.
- Evaluate concepts: objects, handles, descriptors, capabilities, references, namespaces.
- Prepare the model to support future resources: process, thread, file, directory, socket, device, timer, IPC endpoint, shared memory, VM, container.

## Documents That Should Have Been Read
- `PHASES.md` (Phase 19)
- `ARCHITECTURE.md`
- Previous phase context.

## What the Phase Was Expected to Investigate
- Primary implementation language (C vs Rust vs C++) since this phase dictates object orientation.
- The representation of kernel objects (e.g., struct inheritance, opaque pointers).
- Interaction model for userspace (pointers vs file descriptors vs opaque handles).

## Decisions Actually Made
- Language choice: C was formally chosen and documented over Rust/C++ due to existing verified foundations and ABI stability.
- Kernel Object Model: An opaque, handle-based object model was selected.
- A generic `struct kobject` was defined as an embeddable header (or base struct) containing an atomic reference count and type identification.

## Decisions That Should Have Remained Unresolved
- Specific implementations of future objects (e.g., processes, threads, filesystems).
- Advanced memory allocators (the object model should not depend on a specific heap allocator yet).

## Files Expected/Actually Changed
- `kernel/include/object.h` (Created)
- `kernel/core/object.c` (Created)
- `adr/ADR-0004-kernel-object-model.md` (Created)

## Testing Requirements
- Successful compilation. (Because this phase was heavily architectural, deep runtime tests were deferred to Phase 20).

## Exit Criteria
- The problem is understood and alternatives investigated.
- Architecture selected and documented.
- Opaque kernel object structure defined in code.
- ADR recorded.

## Scope Restrictions
- Do not implement the resources themselves (no actual processes or files).

## Scope-Lock Considerations
- This phase locks in the foundational interaction paradigm (handles vs pointers) for all subsequent kernel APIs.

## Architectural Decisions / ADRs Associated with the Phase
- `ADR-0004-kernel-object-model.md`

## Retrospective Discrepancies
- The phase was executed via an "Implementation Plan" and subsequent report, but the formal pre-implementation `PHASE-019-understanding.md` was skipped. The language investigation and architectural analysis occurred, but the formalized process output was missed.
