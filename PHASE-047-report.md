# Phase 47: Correctness and Production-Closure Pass

## Focus
Ensure the scheduler correctly handles starvation, edge cases in yield logic, lock-order inversions, and fair-share scheduling, and verify the production-clean boot state without remaining test artifacts.

## Fixes Applied

1. **Dead Thread Cleanup (Lock-Order Inversion)**
   - Moved `kobject_release()` for dead threads OUTSIDE the `run_queue_lock` in `scheduler_yield()`. 
   - A secondary list (`dead_list`) is built inside the critical section, and resources are dropped safely afterward to prevent deadlock against `thread_table_lock`.

2. **Yield & Scheduling Accounting**
   - Implemented tracking for `current->ticks`, `current->yields`, and `current->context_switches`.
   - `scheduler_yield()` now accounts `vruntime` correctly for timer ticks (charging 1M scaled ticks) while avoiding over-charging on voluntary yields.
   - Enforced strict class precedence: `SCHED_CLASS_NORMAL` explicitly preempts `SCHED_CLASS_BACKGROUND`.

3. **Weighted Selection Starvation Fix (`global_min_vruntime`)**
   - Fixed a starvation bug where newly created threads could severely starve already running long-lived threads due to `global_min_vruntime` drifting away from the running thread's `vruntime` when the run queue is empty.
   - Now tracks `min(current->vruntime, normal_run_queue_head->vruntime)` to accurately maintain `global_min_vruntime`.
   - Resolved infinite execution tie-breakers on `sys_yield` by updating the evaluation heuristic for yield ties.

4. **Production Verification**
   - Cleaned up all integration tests (`test_sched.c`).
   - Removed `test_sched.c` from the linker and build system (`build.sh`).
   - Restored exact production boot sequence and outputs.
   - Successfully verified `CAELUM BOOT STAGE SUCCESS` using the standard production boot verification logic.

## State
- **Phase 47 Status:** CLOSED
- **Next Step:** Ready for Phase 48 (or user's next directive).
