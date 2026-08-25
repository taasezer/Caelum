# PHASE 26 — Context Switching Understanding

## Objective
Implement and validate the low-level context switching mechanism. This involves saving and restoring register state, switching stacks, switching address spaces (CR3), and managing CPU-local state to track the currently executing thread.

## Requirements Extracted from PHASES.md
Implement and validate:
- register state
- stack switching
- address-space switching
- FPU/SIMD state
- CPU-local state
- context-switch accounting

## Dependencies on Previous Phases
- **Phase 24 (Process Model):** Provides the `pml4_phys` (address space) that must be loaded into CR3 during a context switch if the target thread belongs to a different process.
- **Phase 25 (Thread Model):** Provides the `thread_t` object which represents the unit of execution. The thread structure must be extended to hold the stack pointer and register state.
- **Phase 18 (SMP Bootstrap):** Provides `struct cpu_local_data`. This must be extended to track the currently running thread for each CPU.

## Existing Architectural Assumptions
- x86_64 architecture (System V ABI calling convention).
- No actual scheduler yet (Phase 26 only implements the mechanism to switch, not the policy of *when* to switch).
- No userspace execution (Ring 3) yet. We are switching between kernel threads.
- Context switching requires saving callee-saved registers (RBX, RBP, R12-R15) and swapping the stack pointer (RSP) for synchronous switches.
- Interrupt-driven switches (preemption) would require saving the full `iret` frame, but Phase 26 focuses on the fundamental switch mechanism.

## Implementation Boundaries
1. **`struct registers` / Thread extensions:** Extend `thread_t` to include `rsp` (and possibly `rip` or an architecture-specific context struct).
2. **CPU-local state:** Add `thread_t* current_thread` to `struct cpu_local_data` and a mechanism to access it (e.g., via `GS` base, though for now we can pass it or look it up).
3. **Assembly Switch Routine:** `extern void context_switch(uint64_t* old_rsp, uint64_t new_rsp);`
4. **Address Space Switch:** If `next_thread->owner != prev_thread->owner`, write `next_thread->owner->pml4_phys` to `CR3`.
5. **FPU/SIMD:** Issue `fxsave`/`fxrstor` or `xsave`/`xrstor` (for now, basic stubs or explicit save/restore if required, though kernel threads generally don't use FPU. If required, we allocate an FXSAVE region).

## Explicitly Out of Scope
- Scheduling algorithms / timers / preemption logic.
- Ring 3 userspace transitions (`sysret` / `iretq` to ring 3).
- Signal handling.

## Concurrency and Memory-Ordering Considerations
- A thread being switched *to* must not be running on another CPU simultaneously.
- Address space (CR3) switching must be accompanied by appropriate TLB invalidation if required, though writing CR3 flushes the non-global TLB automatically on x86_64.
- CPU-local state (`current_thread`) must only be modified by the CPU itself, avoiding cross-core locking for this specific field.

## Testing Strategy
- Create `kernel/core/context_switch_test.c`.
- Manually set up the stacks for two threads.
- Execute a synchronous switch from a BSP thread to Thread A.
- Have Thread A yield/switch to Thread B.
- Have Thread B switch back to the BSP thread.
- Validate execution traces and verify that variables/registers on the respective stacks remain intact.
- Perform the same test across all CPUs (SMP) to ensure per-CPU state isolation.

## Failure Conditions
- A thread corrupts the stack of another thread.
- CR3 is not swapped, causing a page fault when accessing process-specific memory.
- `current_thread` gets out of sync with the actual executing context.

## Audit Findings & Required Fixes
- **CR3/Address Space (CRITICAL):** The previous implementation passed `0` as the PML4 physical address for processes, meaning CR3 swaps were bypassed. Processes must be assigned a valid `pml4_phys` (using `early_alloc_page()`) containing kernel mappings, and cross-process switching must actually swap CR3.
- **CPU-Local Tracking (HIGH):** `current_thread` was declared but never updated. `thread_switch` must read `MSR_GS_BASE` to fetch `cpu_local_data` and explicitly set `current_thread`.
- **FPU State (HIGH):** The FPU state buffer was entirely unused. `fxsave` and `fxrstor` must be explicitly executed during `thread_switch`.
- **SMP Concurrency (MEDIUM):** Tests only executed on the BSP. The test suite must be deployed onto the APs (`ap_main`) to guarantee multithreaded contextual isolation.
- **First-Run Semantics (LOW):** If a thread's entry function returns, it previously halted the core. It must be updated to call `thread_exit(current_thread)` safely, respecting object lifetimes.

## Exit Criteria
- `context_switch` assembly routine implemented.
- `thread_t` and `cpu_local_data` extended and properly synchronized.
- Address-space switching genuinely implemented (valid `pml4_phys` assigned and loaded).
- FPU/SIMD state preserved (`fxsave`/`fxrstor`).
- AP-driven SMP tests pass natively in QEMU.
- Test infrastructure cleanly removed.
- Production build and boot succeed without regressions.
