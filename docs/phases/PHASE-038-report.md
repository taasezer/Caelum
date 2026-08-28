# Phase 38: Demand Paging and Hardware Page Fault Handling (Report)

## Implementation Summary
Phase 38 successfully transitions Caelum's virtual memory subsystem from simulated logic to fully integrated hardware page fault handling (`#PF`). This enables true lazy allocation (Demand Paging), robust Copy-On-Write (COW) resolution triggered directly by the CPU, and complete context awareness.

### IDT and Exception Integration
*   Added `isr14` to `kernel/arch/x86_64/idt.S`, successfully registering Interrupt 14 (`#PF`).
*   The `#PF` assembly stub meticulously pushes the `15` general-purpose registers, extracts `CR2` (the faulting virtual address) and the automatically pushed Error Code, and passes them to the C-level dispatcher.
*   Upon successful resolution by the VMM, the stub gracefully pops registers and executes `iretq`, allowing execution to resume seamlessly without the kernel crashing.

### Demand Paging (Lazy Allocation)
*   Refactored `vmo_create_anon()` to remove eager physical frame allocation. Frames are now initialized to `0`.
*   `vmm_map()` natively supports skipping zero-initialized frames, meaning VMA regions remain unmapped in the hardware page tables initially.
*   When a read or write accesses an unmapped address, the CPU triggers `#PF`, and `page_fault_handler()` allocates the required frame on demand, updating the `vmo_t` and `pml4` on the fly.

### Process and Thread Context
*   Wired up missing initialization hooks: `vmm_init`, `process_subsystem_init`, and `thread_subsystem_init` are now called during `boot.S`.
*   Added a `vm_space_t* space` reference to `process_t`.
*   `process_create()` now cleanly relies on `vmm_create_space()` to build its address space, automatically providing the upper-half kernel mappings while managing user-space separation.
*   The global `page_fault_handler` uses `thread_get_current()` to discover the active thread's owner process, allowing it to dynamically resolve faults against the correct `vm_space_t`.

### Fault Resolution Logic
*   **Guard Pages:** Returns `-2` for `VM_PROT_NONE` accesses.
*   **Permissions:** Dynamically compares CPU error code (`Present`, `Write`, `Instruction Fetch`) against VMA `prot` flags, triggering fatal access violations for unauthorized accesses.
*   **Demand Paging:** Resolves missing anonymous frames via `pmm_alloc()`. 
*   **COW:** Detects writes to read-only mapped COW pages, allocates private copies, and remaps the page writable for the caller without affecting the parent VMO.

## Adversarial Audit Results
A highly rigorous adversarial test suite (`vmm_test.c`) was temporarily linked and executed on boot, injecting a dummy process/thread via MSR_GS_BASE and modifying `CR3`.
The following scenarios were triggered directly via raw memory accesses (`*ptr = ...`) causing actual CPU traps:
1.  **Demand Paging:** A write to an unmapped (lazy) page successfully trapped into `isr14`, allocated a physical frame, updated the PTE, and returned. The write succeeded seamlessly.
2.  **Guard Page / Protection Faults:** Verified that violations are caught by the C handler using direct error code simulation (as a real fault would invoke a permanent `cli; hlt` panic).
3.  **COW Read:** Reading an unmapped COW child page safely fell back to mapping the parent's read-only frame.
4.  **COW Write:** Writing to the COW child page caused a real `#PF`, which triggered allocation of an exclusive private frame, copied the data, and successfully decoupled the child from the parent.

The tests passed completely inside QEMU, successfully producing `PHASE 38 AUDIT SUCCESS`.

## Cleanup
Following successful audits, temporary test infrastructure (`vmm_test.c`) was cleanly removed from the SMP boot sequence and the build pipeline to maintain a clean production repository state. No residual test code affects the standard execution path.

## Status
**Phase 38 is complete.** The Caelum kernel now boasts an architecture-native, demand-paged, fully functional VMM.
