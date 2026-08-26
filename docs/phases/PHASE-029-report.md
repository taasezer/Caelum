# Phase 29 - Final Report (Syscall Stability)

## Verdict: PASS

## Summary of Accomplishments

Phase 29 defined the core ABI stability model, feature discovery mechanisms, and extension strategies for Caelum's system calls. The syscall ABI is now formally stabilized and robust against future changes. In addition, an independent adversarial audit correctly identified and resolved a crucial lifecycle leak in `SYS_EXIT` introduced during this phase.

1.  **ABI Stability Definition (`syscall.h`):** Formally codified the SysV AMD64 syscall calling convention (`RAX` for syscall number and return value; `RDI`, `RSI`, `RDX`, `R10`, `R8`, `R9` for arguments). Explicitly documented that `RCX` and `R11` are destroyed by the hardware `syscall` instruction.
2.  **Syscall Family Stability:** Established that existing syscall family base IDs (e.g., `SYSCALL_FAMILY_PROCESS 0x100`) and assigned indices are immutable.
3.  **Extension Mechanism:** Formally mandated that any userspace pointer to a struct passed as a syscall argument MUST contain `uint64_t size` as its first member. This explicitly allows future backwards-compatible API extensions.
4.  **Deprecation Mechanics:** Codified that deprecated syscalls will permanently return `ERR_NOT_SUPPORTED` (`-ENOSYS`) and their indices will never be re-used, preventing race conditions or ABI confusion for legacy binaries.
5.  **Dynamic Feature Discovery (`SYS_FEATURE_CHECK`):** Implemented `SYS_FEATURE_CHECK` (`0xB01`) in the `SYSCALL_FAMILY_SYSINFO` family. This syscall allows userspace binaries to query the presence of syscall families or capabilities gracefully at runtime.
6.  **Independent Adversarial Audit & Findings:**
    *   **RCX/R11 Validation:** Re-verified that `syscall.S` correctly avoids leaking kernel information into `RCX` and `R11`, effectively allowing hardware semantics to seamlessly transition back to `RIP` and `RFLAGS` via `sysretq`.
    *   **CPU Freeze / Thread Leak Fixed:** The audit identified that calling `SYS_EXIT` incorrectly halted the CPU forever with interrupts disabled (`cli; hlt`) while executing on the thread's own stack, without reaping the thread object. This was completely repaired. `sys_exit` now mirrors the graceful teardown of `thread_return_handler`, safely switching to the embedded graveyard stack, fully releasing the thread reference, and correctly halting the core until proper preemptive scheduling is implemented.
7.  **Final Cleanup:** Permanently scrubbed all `syscall_test.c`, `syscall_audit.c` logic, `smp.c` testing hooks, and temporary `build.sh` artifact links.

## Verification Evidence

- **Feature Discovery:** The custom `user_payload` correctly queried the kernel for `SYSCALL_FAMILY_PROCESS` (returning supported) and `0xF00` (returning unsupported), verifying the logic.
- **Register Preservation:** Validated that the `syscall.S` assembly appropriately restores all callee/caller saved registers safely while safely ignoring the HW-clobbered `RCX` and `R11` registers.
- **Thread Reaping on SYS_EXIT:** Verified that `sys_exit` now jumps to `thread_reap_and_halt`, gracefully dropping the final reference and avoiding an infinite un-reaped CPU lock on the active kernel stack.
- **Clean Environment:** The final SMP production build compiled cleanly without test assertions or temporary infrastructure.
- **Boot Success:** QEMU verified that the kernel successfully initializes the SMP cores and memory without any lingering test payloads crashing the boot sequence.

## Next Steps

With Phase 29 finalized, the kernel's core foundational architecture for compute, memory protection, and secure ABI transitioning is completely verified. Caelum is now ready to begin Part VI: Memory, starting with Phase 30 (Physical Memory Architecture).
