# Phase 43: Shared Memory (VMOs + IPC)

## Overview
Phase 43 implements Shared Memory and integrates Virtual Memory Objects (VMOs) with the IPC system. This phase ensures that two distinct and isolated user-space processes (running in independent virtual address spaces with unique CR3 roots) can share physical memory using VMO capability handles passed over IPC.

## Completion & Verification
The Phase 43 implementation has successfully passed its final production-cleanup audit. The verification was conducted via a temporary test harness and successfully proved all rigorous requirements before being cleanly removed from the production codebase.

### Requirements Proven
1. **Independent Process Isolation**: Process A and Process B were confirmed to be entirely separate `process_t` objects.
2. **Independent Address Space (CR3) Isolation**: Process A and Process B were confirmed to have distinctly different `vm_space_t` objects, and their PML4 roots (CR3s) were strictly separated.
3. **Shared Memory Backing Invariance**: The physical backing of the shared memory page was verified. `phys(A_VA) == phys(B_VA)` evaluated to `true`, demonstrating that `0x40000000` in A and `0x50000000` in B map to the identical underlying physical memory.
4. **COW Exemptions**: The `vmm.c` page fault handler properly recognizes shared mappings (same `curr->vmo->frames[frame_idx]`). It correctly installs physical mappings with write permissions (based on `curr->prot`) rather than duplicating the frame via Copy-On-Write (COW).
5. **IPC Capability Transfer**: VMO handles can be successfully transferred using `sys_ipc_send` and `sys_ipc_recv`.

### Final Cleanup Audit
Following the successful validation:
- All temporary test-specific files (`shm_test.c`, `shm_test_user.S`) were permanently deleted.
- All temporary hooks within `sys_exit`, `sys_yield`, and temporary testing syscalls (`SYS_TEST_DONE`) were cleanly removed.
- `build.sh` was reverted to its clean, production-only configuration (no test dependencies).
- The final SMP QEMU compilation and boot (`build.sh`) successfully verified a clean execution, printing `CAELUM BOOT STAGE SUCCESS` with no residual test pollution.

## Design Highlights
- VMO Handles are passed through `IPC` messages.
- The VMM handles `VMO_TYPE_ANON` mappings efficiently. Lazy mapping ensures pages are installed upon first access, while preserving the structural relationship mapping the exact same physical frames without COW intervention.
- The reference counts of VMO objects are automatically synchronized, maintaining the physical backing until all process mappings and handle references are closed.

## Status
**Phase 43 is COMPLETE.** The system is in a pristine, production-ready state. No further development is required for Phase 43.
