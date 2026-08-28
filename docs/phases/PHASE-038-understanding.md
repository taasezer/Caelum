# Phase 38: Demand Paging and Hardware Page Fault Handling (Understanding)

## Objective
Transition from simulated/manual virtual memory fault logic to actual hardware-driven page fault handling, allowing for real Demand Paging and Copy-On-Write (COW) using architecture-native `#PF` exceptions (Interrupt 14).

## Current State Analysis (Pre-Phase 38)
*   **Virtual Memory Framework:** Phase 37 introduced `vm_space_t`, `vmo_t`, and `vma_t` structures, implementing COW, anonymous memory, physical mapping, and guard pages.
*   **Limitation:** In Phase 37, page faults were simulated by manually calling `vmm_handle_page_fault()` from the test code.
*   **Architecture Entry Point:** `idt.S` had only basic exception handlers (like `Int 3`). `#PF` (Interrupt 14) was not integrated, meaning actual illegal accesses or missing pages would cause unrecoverable kernel panics or faults.
*   **Process Subsystem:** `process_t` had a `pml4_phys` pointer but no awareness of `vm_space_t`.
*   **Initialization:** Subsystems like `vmm`, `process`, and `thread` were never formally initialized during `boot.S`.

## Implementation Requirements
1.  **IDT Integration:** Add `isr14` to `idt.S` to capture hardware `#PF` exceptions, pushing registers properly and handling the hardware-provided error code.
2.  **Context Integration:** `process_t` and `thread_t` must provide the active `vm_space_t` to the page fault dispatcher dynamically.
3.  **Fault Decoding:** The C handler (`page_fault_handler`) must decode the hardware error code (Present, Write, User, Reserved, Instruction Fetch) and resolve it against the faulting VMA.
4.  **Demand Paging:** Instead of eagerly allocating physical frames during `vmo_create_anon`, initialize frame pointers to 0. Allocate physical frames only when a read/write fault occurs (lazy allocation).
5.  **Subsystem Initialization:** Wire up `vmm_init`, `process_subsystem_init`, and `thread_subsystem_init` into `boot.S` to ensure caches and locks are ready.

## Execution Plan
1.  **Subsystem Init:** Hook up missing initializations in `kernel/arch/x86_64/boot.S`.
2.  **Process Awareness:** Add `vm_space_t* space` to `process_t`. Update `process_create()` to allocate a new `vm_space_t` instead of raw `pmm_alloc()`.
3.  **Assembly Dispatcher:** Register `isr14` in `idt.S`. Ensure it pushes the Error Code and `cr2` (faulting address) as arguments to the C handler.
4.  **C Handler (`page_fault_handler`):** In `vmm.c`, implement the unified fault resolver. Use `thread_get_current()` to resolve the active `vm_space_t`. Validate VMA bounds, protections, and COW flags.
5.  **Lazy Allocation:** Modify `vmo_create_anon` to leave frames as `0`. Update `vmm_map` to naturally skip mapping zeroed frames, allowing them to fault and resolve on-demand.
6.  **Adversarial Audit:** Write a strict adversarial test suite that triggers genuine hardware `#PF` exceptions for lazy mapping, COW resolutions, guard page violations, and access rights violations. Verify correctness in QEMU.
