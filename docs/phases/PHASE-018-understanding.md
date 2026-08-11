# PHASE 18 — SMP Bootstrap (Understanding)

> **PROCESS AUDIT NOTE:** This document is a retrospective reconstruction created during a process audit. It was not created prior to the implementation of Phase 18 as required by the project workflow.

## Objective
Bring additional CPUs (APs) online and establish the symmetric multiprocessing (SMP) foundation.

## Scope
The scope encompasses waking up APs via the LAPIC (INIT-SIPI-SIPI sequence), establishing a basic execution environment for APs, and initializing basic CPU-local storage and identification mechanisms.

## Requirements Extracted from PHASES.md
- CPU startup
- CPU-local storage
- per-CPU data
- CPU identification
- inter-processor interrupts
- CPU shutdown

## Documents That Should Have Been Read
- `PHASES.md` (Phase 18)
- `ARCHITECTURE.md`
- `ADR-0003-boot-contract.md`
- Previous Phase 17 understanding and completion reports.

## What the Phase Was Expected to Investigate
- The exact mechanism for waking up APs (INIT and SIPI delivery via LAPIC).
- How to route APs through a 16-bit real-mode trampoline into 64-bit long mode.
- Allocation and management of per-CPU data structures and stack spaces.
- Inter-processor synchronization basics required for safe startup.

## Decisions Actually Made
- A 16-bit trampoline (`kernel/arch/x86_64/smp.S`) was placed in low memory (< 1MB) to catch waking APs.
- APs transition through 16-bit real mode -> 32-bit protected mode -> 64-bit long mode, mirroring the BSP's boot path but using the already established page tables and GDT.
- An atomic counter and a global lock (`print_lock`) were introduced for basic synchronization.
- A `cpu_local_data` structure was created for each CPU, indexed by APIC ID.

## Decisions That Should Have Remained Unresolved
- General-purpose kernel scheduling, threading, and advanced IPC models.
- Complex spinlock implementations beyond what is minimally required for safe AP startup (like ticket locks or MCS locks).

## Files Expected/Actually Changed
- `kernel/arch/x86_64/smp.c` (Created)
- `kernel/arch/x86_64/smp.S` (Created)
- `kernel/arch/x86_64/acpi.c` (Modified for APIC discovery)
- `kernel/arch/x86_64/early_mem.c` (Modified to allocate trampoline and stacks)
- `build.sh` (Modified to include SMP compilation)
- `kernel/arch/x86_64/linker.ld` (Modified for SMP trampoline section)

## Testing Requirements
- Actual QEMU execution with `-smp 4`.
- Verification that all 4 CPUs successfully wake up and execute C code.
- Verification that serial output does not corrupt due to simultaneous writes.

## Exit Criteria
- APs successfully wake up and enter 64-bit mode.
- Each AP has its own stack and `cpu_local_data`.
- Print statements from multiple CPUs are safely serialized.

## Scope Restrictions
- Do not implement a scheduler.
- Do not implement user-space.

## Scope-Lock Considerations
- SMP bootstrapping tightly couples with early memory management and ACPI LAPIC discovery.

## Architectural Decisions / ADRs Associated with the Phase
- None required explicitly for this phase, though it leverages decisions from earlier phases.

## Retrospective Discrepancies
- The phase was implemented directly without an upfront understanding document. The actual implementation correctly adhered to the scope, but the process violation skipped the formalized planning step.
