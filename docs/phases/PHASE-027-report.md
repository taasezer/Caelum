# Phase 27 - Final Report (Userspace ABI)

## Verdict: PASS (After Audit & Fixes)

## Summary of Accomplishments

Phase 27 implements the x86-64 `SYSCALL`/`SYSRET` mechanism, establishing the architectural foundation for the Userspace ABI. An independent adversarial audit revealed latent bugs in the original implementation which were fixed.

1.  **GDT Adjustments for `SYSRET`:** The Global Descriptor Table (`gdt.S`) was modified to satisfy the strict contiguous segment requirements of the `SYSRET` instruction. `USER_CODE` (0x20) and `USER_DATA` (0x18) were correctly swapped to form the required order.
2.  **MSR Initialization:** Added support for `MSR_STAR`, `MSR_LSTAR`, and `MSR_FMASK`. 
    *   **Audit Fix:** The initial implementation only masked `RFLAGS.IF` (0x200), leaving the Trace Flag (`TF`) unmasked. This allowed userspace to set `TF`, execute `SYSCALL`, and trigger a `#DB` immediately in CPL=0 before `swapgs` executed, which would cause a triple fault due to no `#DB` handler. `FMASK` is now securely set to `0x47700` (masking `IF`, `TF`, `DF`, `AC`, `NT`, `IOPL`).
3.  **Syscall Assembly Stub (`syscall.S`):** Implemented a robust entry stub (`syscall_entry`) and exit stub (`sysretq`).
    *   `swapgs` handles transitioning between the user and kernel `GS` domains securely.
    *   Saves the user `RSP` into the newly added `scratch_rsp` field in `struct cpu_local_data`.
    *   Loads the kernel stack pointer from the current thread's `kernel_stack_base`.
    *   Preserves all general-purpose registers into a `syscall_frame` on the kernel stack.
    *   **Audit Fix:** The frame previously saved CS as `0x20` and SS as `0x18` (RPL=0). This was fixed to `0x23` and `0x1B` (RPL=3) so the stack frame is fully compatible with a future `iretq` fallback context-switch.
4.  **C-Level Syscall Dispatcher (`syscall.c`):** Created a standard `syscall_handler` that takes a pointer to `syscall_frame`, which forms the basis for dispatching real system calls in later phases.
5.  **Per-CPU Scratch Space:** Added `scratch_rsp` to `struct cpu_local_data`.
6.  **Adversarial Audit Verification:** An independent audit test manually mapped an executable payload at `0x400000`, forced a Ring 3 transition using `iretq` with RPL=3 segments, executed `SYSCALL`, printed a debug trace from the kernel handler, returned via `sysretq`, and hit an infinite loop in Ring 3 successfully.

## Verification Evidence

- **SMP & MSR:** QEMU output confirms the kernel boots without fault and `syscall_init_cpu` runs on the BSP and all APs.
- **Ring 3 Transition & Syscall:** The audit payload verified CPL3 execution, successfully generated a SYSCALL, swapped stacks and GS, preserved context, and returned to CPL3 to resume execution.
- **Cleanup:** All temporary test code (`syscall_test.c`, `smp.c` hooks) was completely eradicated.
- **Final Build:** The clean production kernel builds successfully and boots without any test pollution.

## Next Steps

With Phase 27 fully verified and audited, Caelum is ready for Phase 28, where the process loader and true system calls can be implemented.
