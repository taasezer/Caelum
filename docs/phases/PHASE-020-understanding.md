# PHASE 20 — Resource Lifetime (Understanding)

> **PROCESS AUDIT NOTE:** This document is a retrospective reconstruction created during a process audit. It was not created prior to the implementation of Phase 20 as required by the project workflow.

## Objective
Establish the lifecycle semantics of kernel resources to ensure safe memory management, avoiding use-after-free and double-free vulnerabilities across concurrent contexts.

## Scope
The scope includes defining ownership, reference counting mechanics, destruction paradigms (e.g., custom destructors for specific object types), and integrating these with the `kobject` model.

## Requirements Extracted from PHASES.md
- ownership
- reference counting
- destruction
- orphaning
- inheritance
- duplication
- transfer
- revocation
- Must work across C and Rust.

## Documents That Should Have Been Read
- `PHASES.md` (Phase 20)
- `ADR-0004-kernel-object-model.md`
- Previous phase context.

## What the Phase Was Expected to Investigate
- How to implement atomic reference counting safely across SMP architectures.
- The invocation pattern for object-specific destructors.
- Safe retain/release semantics, especially the `try_retain` mechanic to handle objects that are concurrently being destroyed.

## Decisions Actually Made
- Implemented C11 `__atomic` builtins (`__atomic_add_fetch`, `__atomic_sub_fetch`, `__atomic_compare_exchange_n`) for SMP-safe reference counting.
- Introduced `kobject_retain`, `kobject_release`, and `kobject_try_retain`.
- Implemented a `destroy_func` function pointer embedded in the object initialization, avoiding a virtual method table.
- Simulated destruction using a statically allocated test object instead of requiring a full dynamic heap allocator.

## Decisions That Should Have Remained Unresolved
- Dynamic memory allocation (`kmalloc` / general heap). The focus remained purely on the lifetime semantics independently of the allocator.

## Files Expected/Actually Changed
- `kernel/include/object.h` (Modified)
- `kernel/core/object.c` (Modified)
- `kernel/core/lifetime_test.c` (Created)
- `adr/ADR-0005-resource-lifetime.md` (Created)
- `kernel/arch/x86_64/smp.c` (Modified for testing hooks)
- `build.sh` (Modified to include testing logic)

## Testing Requirements
- A robust SMP concurrency test proving that concurrent retains and releases correctly balance and trigger destruction exactly once.

## Exit Criteria
- Reference counting implementation is complete and SMP-safe.
- Object destruction is strictly tied to reference count reaching zero.
- ADR recorded.

## Scope Restrictions
- Do not implement the kernel heap.
- Do not implement actual processes or resource endpoints.

## Scope-Lock Considerations
- Atomic reference counting becomes the core dependency for handles and concurrency.

## Architectural Decisions / ADRs Associated with the Phase
- `ADR-0005-resource-lifetime.md`

## Retrospective Discrepancies
- The pre-implementation understanding document was skipped. The phase proceeded directly to implementation and testing based on verbal authorizations. The implementation itself adhered strictly to the requirements without overstepping into heap allocators.
