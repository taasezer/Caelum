# Phase 24 Completion Report: Process Model

## Objective
Establish the kernel's process model, defining resource ownership, handle table relationships, parent/child lifecycle, and safe PID allocation, according to the Phase 24 requirements in `PHASES.md`.

## Files Created/Modified
### Created
- `docs/phases/PHASE-024-understanding.md`: Architectural documentation and requirements extraction.
- `kernel/include/process.h`: Process structure definition and APIs.
- `kernel/core/process.c`: Implementation of the process model.

### Modified
- `kernel/include/handle.h` and `kernel/core/handle.c`: Refactored to define `struct handle_table` explicitly and pass it per-process, transitioning away from the Phase 21 global handle table. Added teardown barrier logic.

## Independent Audit and Corrections
The initial completion of Phase 24 contained two severe architectural bugs that were caught during an independent audit. Both have been subsequently fixed and rigorously regression-tested.

### 1. 32-bit PID Bug (Fixed)
**Original Report Claim:** "Uses an atomic, monotonic 64-bit counter (next_pid). At 64 bits, PID exhaustion or stale PID reuse is virtually impossible."
**Correction:** This claim was **INCORRECT**. The original implementation used a 32-bit atomic operation (`atomic_fetch_add_u32`), which truncated the 64-bit PID counter and introduced a critical race condition around the 32-bit wrap threshold.
**Fix Implemented:** Because `process_create` is completely protected by the `process_table_lock` write-lock, atomics are unnecessary. The 32-bit atomic instruction and wrap check were removed. PID allocation is now a genuine, safe 64-bit increment (`proc->pid = next_pid++;`).

### 2. Handle Table Concurrency Bug (Fixed)
**Original Flaw:** During `process_exit()`, the kernel iterates over the local handle table to close existing handles. However, a concurrent execution context (such as an AP hitting a rogue syscall) could theoretically invoke `handle_create()` after `process_exit()` had swept an index, leading to a leaked handle and an un-releasable `kobject`.
**Fix Implemented:** Introduced a permanent teardown barrier. `struct handle_table` now contains `bool is_dead`. `process_exit()` locks the handle table, sets `is_dead = true`, and releases the lock before sweeping the table. Both `handle_create` and `handle_duplicate` fail cleanly if they encounter `is_dead == true`. 

## Actual Commands and Tests Executed
A rigorous regression test harness (`process_test.c`) was temporarily introduced to validate the fixes.
1. **Compilation:** `bash build.sh` compiled the kernel with the test harness.
2. **Tests Run:** 
   - **Test A:** Validated that PID allocation successfully utilizes the 64-bit bounds and that destroyed processes are unreachable.
   - **Test B:** Spawned a deliberate race condition where 3 APs attempted to spam `handle_create()` while the BSP invoked `process_exit()`. The `is_dead` barrier correctly blocked late creations, resulting in a perfectly clean handle table and an un-leaked `kobject` refcount of 1 prior to final destruction.

## Actual QEMU Results
The tests were executed by the BSP and all 3 APs concurrently. 
```text
CAELUM SMP INIT SUCCESS
CAELUM LIFETIME TEST SUCCESS
PROCESS TEST SUCCESS
CAELUM BOOT STAGE SUCCESS
SUCCESS: Kernel booted, memory initialized, ACPI tables discovered, and PROCESS tests passed!
```

## Cleanup Performed
- **Removed:** `kernel/core/process_test.c` (Deleted).
- **Unhooked:** Removed `process_test_execute()` calls from `smp.c` (`smp_init` and `ap_main`).
- **Cleaned:** Reverted `build.sh` to remove `process_test.o` and the test output grep check.

## Final Production-Build Result
Executed `bash build.sh` with the fully cleaned production tree.
Result:
```text
[BUILD] Compiling kernel stub...
...
[TEST] Running QEMU headlessly (UEFI)...
...
[VERIFY] Checking serial output for success string...
=====================================
SUCCESS: Kernel booted, memory initialized, and ACPI tables discovered!
=====================================
```
The kernel compiled, linked, and booted flawlessly, with all Phase 24 architecture safely integrated and audited.

## Phase 24 Exit Criteria Checklist
- [x] `process` object defined.
- [x] Address space field established (`pml4_phys`).
- [x] Resource ownership defined (Per-process `handle_table` refactor).
- [x] Parent/child relationships modeled and appropriately refcounted.
- [x] Process lifecycle and exit semantics implemented (`process_exit`).
- [x] PID 64-bit safety and handle teardown barriers verified.
- [x] Actual QEMU execution performed.
- [x] Temporary test code removed.
- [x] Final clean production build verified.
- [x] Later phases (Context Switching, Userspace, Syscalls) were strictly avoided.

## Conclusion
Phase 24 independently passes the post-audit verification. Ready to proceed to Phase 25 (Thread Model).
