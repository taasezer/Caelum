# PHASE 24 — Process Model Understanding

## Objective
Establish the kernel's process model. Define the `process` object, address space ownership, resource ownership, process lifecycle, PID allocation, and parent/child relationships.

## Requirements Extracted from PHASES.md
Define:
- process
- address space
- resource ownership
- parent/child relationships
- process lifecycle
- exit semantics
- process groups if required

## Scope
Phase 24 is responsible for defining and implementing the kernel-level representation of a Process (`struct process`).
**What must explicitly NOT be implemented yet:**
- Context switching (Phase 26)
- Thread model (Phase 25)
- Userspace execution / rings (Phase 27)
- Syscalls (Phase 28)
- ELF loading / scheduling

## Dependencies on Phases 19-23
- **Phase 19-20 (Object Model & Lifetime):** A process is a Kernel Object. `struct process` must embed `struct kobject` and participate in the atomic reference counting model (`kobject_retain` / `kobject_release`).
- **Phase 21 (Handles):** A process is the owner of resources. Instead of a single global handle table, the handle table architecture must be adapted or associated with processes, meaning `struct process` will own a `struct handle_table` or represent the scope of handles.
- **Phase 22 (Error Model):** Process creation/lookup failures must use established kernel error codes (e.g., `ERR_NO_MEMORY`, `ERR_NOT_FOUND`).
- **Phase 23 (Synchronization):** Process state transitions, PID allocation, and parent/child lists must be protected by spinlocks or atomics.

## Proposed Process Architecture
1. **Data Structure:** 
   ```c
   typedef struct process {
       struct kobject kobj; // Must be first member for casting
       uint64_t pid;
       uint64_t pml4_phys; // Address space
       
       spinlock_t lock; // Protects mutable process state
       int state; // CREATED, RUNNING, ZOMBIE, DEAD
       
       struct process* parent; // Reference to parent
       // (Children list would require dynamic allocation or intrusive lists, 
       // for Phase 24 we can just track parent reference and a bounded child count for testing).
   } process_t;
   ```
2. **PID Allocation:** We will use a monotonically increasing `uint64_t` atomic counter for PIDs. At 64 bits, PID reuse is impossible in practice, ensuring safety against stale PID lookup.
3. **Handle Table Relationship:** `struct process` will have a pointer or embedded structure for its `handle_table`. For this phase, we can just define the field.
4. **Lifecycle & Exit Semantics:** 
   - `process_create()` allocates PID, initializes kobject, sets state to CREATED.
   - `process_exit()` sets state to DEAD, releases references to its handle table and parent, and drops its own execution reference. The object is finally destroyed when its kobject refcount reaches 0.
5. **SMP/Concurrency:** Global process list or PID lookup will be protected by a global `rwlock_t`. Internal process state is protected by `process->lock`.

## Execution and Verification Strategy
Create `kernel/core/process_test.c`:
- Test process creation and `pid` uniqueness.
- Test parent/child relationship and refcounting (parent refcount increases when child is born, decreases when child dies).
- Test concurrent process creation across 4 CPUs to verify PID allocation and global locking.
- Test process destruction and kobject `destroy` callback invocation.
- Execute in QEMU, verify via serial output, and clean up afterwards.
