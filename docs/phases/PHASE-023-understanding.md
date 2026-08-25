# PHASE 23 — Kernel Synchronization Primitives

## Objective
Establish a robust foundation for kernel synchronization primitives that provide memory safety, data integrity, and deterministic execution in a multicore (SMP) environment.

## Requirements Extracted from PHASES.md
- atomics
- spinlocks
- mutexes
- reader/writer locks
- semaphores
- condition variables
- wait queues
- futex-like mechanisms
- lock-free structures where justified

## Scope
Given that the Process Model (Phase 24), Thread Model (Phase 25), and Context Switching (Phase 26) are not yet implemented, the actual blocking mechanisms for high-level primitives (mutexes, semaphores, condition variables, wait queues) cannot fully suspend and resume threads.

Therefore, the scope of Phase 23 focuses on the **implementable and testable** subset of synchronization:
1. **Atomics**: Wrappers around compiler built-ins for explicit memory ordering.
2. **Spinlocks**: Ticket spinlocks (to guarantee fairness and prevent starvation).
3. **Reader/Writer Spinlocks**: To allow concurrent reads and exclusive writes.
4. **Architectural Layout**: Acknowledge that blocking primitives will be fully defined and operational in Phase 25/26. We will focus strictly on what can be achieved and tested now.

## Dependencies on Previous Phases
- Depends on Phase 16 (SMP) for multi-core execution and testing.
- Depends on Phase 22 (Error Model) for `ASSERT` and `PANIC` on invalid lock states (e.g., unlocking an unlocked lock, detecting deadlocks).

## Existing Architectural Constraints
- Execution is strictly running in ring 0 without userspace.
- We have no dynamic memory allocator (kmalloc), so locks will be statically allocated or embedded into structures.
- No thread context structures exist.

## Current Implementation State
- Currently using a naive test-and-set spinlock (`print_lock`) inside `smp.c` which does not disable interrupts and has no fairness guarantees.

## Technical Approach
1. Create `kernel/include/sync/atomic.h` (atomic wrapper functions).
2. Create `kernel/include/sync/spinlock.h` and `kernel/core/spinlock.c`. We will use a ticket lock algorithm because it prevents starvation (FIFO ordering). We will also include an interrupt-safe variant (`spinlock_acquire_irqsave` / `spinlock_release_irqrestore`).
3. Create `kernel/include/sync/rwlock.h` and `kernel/core/rwlock.c` (reader/writer spinlocks).
4. Implement rigorous SMP tests where multiple APs and the BSP concurrently mutate a shared resource using the newly implemented primitives.

## Files Expected to Change
- `docs/phases/PHASE-023-understanding.md` (New)
- `kernel/include/sync/atomic.h` (New)
- `kernel/include/sync/spinlock.h` (New)
- `kernel/core/spinlock.c` (New)
- `kernel/include/sync/rwlock.h` (New)
- `kernel/core/rwlock.c` (New)
- `kernel/arch/x86_64/smp.c` (Modify - to add tests, then revert)
- `kernel/core/sync_test.c` (New temporary test file)
- `build.sh` (Modify)

## Testing Strategy
- **Actual SMP Execution**: Use the BSP and 3 APs to concurrently increment a shared counter 1,000,000 times using a ticket spinlock. Verify the final count is exactly 4,000,000.
- **Contention & Starvation**: Ticket locks inherently prevent starvation.
- **Interrupt States**: Test acquiring a lock while saving interrupt state, and restoring it upon release.
- **RW Lock Testing**: Test multiple readers running concurrently, while writers are granted exclusive access.
- **Cleanup**: Remove the tests and restore `smp.c` and `build.sh` to production readiness after verification.

## Failure Conditions
- The shared counter doesn't reach the exact expected value (indicates broken atomic/spinlock).
- Deadlocks (system freezes or timeouts in QEMU).
- Missing memory barriers causing reordering anomalies.
- General Protection Faults or Triple Faults during synchronization.

## Concurrency and Memory-Ordering Considerations
- Must use `__ATOMIC_ACQUIRE` on lock operations and `__ATOMIC_RELEASE` on unlock.
- Must disable interrupts (`cli`) before acquiring a spinlock that can be shared with an interrupt handler, and restore the previous interrupt state on release (`pushfq`/`popfq` equivalent) to prevent deadlocks from ISRs.

## Exit Criteria
- Primitives implemented and tested successfully on SMP.
- All temporary test files and hooks removed.
- Production build clean.
- Final QEMU execution successful.
- No Phase 24+ functionality introduced.
