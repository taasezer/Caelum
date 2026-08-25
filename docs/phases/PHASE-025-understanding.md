# PHASE 25 — Thread Model Understanding

## Objective
Establish the kernel's thread model. Define the `thread` object, its relationship to processes, thread identity, lifecycle, and thread-local storage concepts.

## Requirements Extracted from PHASES.md
Define:
- kernel threads
- userspace threads
- thread-local storage
- thread lifecycle
- thread identity
- thread ownership

## Scope
Phase 25 is responsible for defining and implementing the kernel-level representation of a Thread (`struct thread`).
**What must explicitly NOT be implemented yet:**
- Context switching / Stack switching (Phase 26)
- Register state management (Phase 26)
- Userspace execution / rings (Phase 27)
- Syscalls (Phase 28)
- Actual scheduling algorithms

## Dependencies
- **Phase 19-20 (Object Model):** `struct thread` must embed `struct kobject` and participate in atomic reference counting.
- **Phase 24 (Process Model):** Threads must be owned by a `struct process`. The process provides the address space and handle table.
- **Phase 23 (Synchronization):** Thread state transitions and TID allocation must be protected by spinlocks or atomics.

## Existing Architectural Constraints
- No dynamic memory allocator (`kmalloc`). We will use a statically allocated bounded `thread_table`.
- Context switching is not yet active, so threads cannot actually "run" or "block" in the traditional sense yet. The lifecycle states are structural.

## Technical Approach
1. **Data Structure:**
   ```c
   typedef struct thread {
       struct kobject kobj; // Inherits kobject
       uint64_t tid;
       struct process* owner; // Process ownership
       
       spinlock_t lock;
       int state; // CREATED, RUNNING, BLOCKED, DEAD
       bool is_user_thread; // Kernel vs Userspace thread flag
       uint64_t tls_base; // Thread-local storage (FS/GS base)
   } thread_t;
   ```
2. **TID Allocation:** Uses a 64-bit monotonic counter, correctly protected by a lock (like the fixed PID allocator), avoiding the 32-bit atomic truncation bug.
3. **Thread Ownership:** A thread takes a reference (`kobject_retain`) to its owning process to ensure the process address space is not destroyed while the thread exists.
4. **Lifecycle & Exit Semantics:**
   - `thread_create()` allocates TID, initializes kobject, sets state to CREATED, retains parent process.
   - `thread_exit()` sets state to DEAD, releases the reference to the parent process.
5. **SMP/Concurrency:** Global thread list or TID lookup protected by a global `rwlock_t`. Internal state protected by `thread->lock`.

## Execution and Verification Strategy
Create a temporary `kernel/core/thread_test.c`:
- Test thread creation and 64-bit TID uniqueness.
- Test ownership refcounting (process refcount increases when a thread is created, decreases when thread exits).
- Test concurrent thread creation across all 4 CPUs to verify TID allocator safety and global locking.
- Execute in QEMU, verify via serial output, and clean up.

## Out of Scope
- Actually executing the thread (Phase 26).
- Allocating kernel stacks (Phase 26).

## Exit Criteria
- `thread` object defined and integrated with `process` and `kobject`.
- Thread lifecycle and ownership correctly managed.
- Actual QEMU execution performed concurrently across all CPUs.
- Temporary test code removed.
- Final clean production build verified.
- No Phase 26+ functionality introduced.
