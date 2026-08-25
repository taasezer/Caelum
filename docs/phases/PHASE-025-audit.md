# Phase 25 Independent Audit Report

## Verdict: PASS (Fixes applied and Phase 25 is genuinely complete)

The independent audit of Phase 25 revealed a critical lifecycle vulnerability and a structural resource leak. Both issues were systematically fixed, and targeted regression tests confirmed the absence of leaks and dead-process creation races. All regression tests were successfully removed, and the kernel boots cleanly in production configuration.

---

### ISSUE 1: Thread creation in DEAD processes (CRITICAL)

**Exact file**: `kernel/core/thread.c`  
**Relevant function**: `thread_create()`  

**Why it is incorrect**: 
`thread_create()` blindly acquires a reference to the `owner` process without checking the process's current lifecycle state. It is possible to spawn a new thread inside a process that has already called `process_exit()` and transitioned to `PROCESS_STATE_DEAD`. 

**Concrete failure scenario**: 
Thread A calls `process_exit()`, which marks the process as `DEAD` and permanently destroys its handle table (setting `is_dead = true` as implemented in Phase 24). Concurrently, a rogue syscall or an asynchronous kernel event calls `thread_create()` to spawn Thread B in the same process. Thread B successfully initializes, takes a reference to the dead process, and begins executing. Thread B attempts to open a handle, but the handle table is destroyed. Thread B is now trapped executing inside a structurally zombie process container, violating the fundamental guarantee that a dead process ceases all execution.

**Violation**: 
Violates Phase 24 process semantics (a dead process cannot spawn threads) and Phase 25 thread ownership safety.

**Exact recommended fix**: 
In `thread_create()`, acquire `owner->lock` and check `owner->state` before retaining the object:
```c
thread_t* thread_create(struct process* owner, bool is_user) {
    if (owner) {
        uint64_t owner_flags = spinlock_acquire_irqsave(&owner->lock);
        if (owner->state == PROCESS_STATE_DEAD) {
            spinlock_release_irqrestore(&owner->lock, owner_flags);
            return NULL; // Cannot spawn thread in a dying/dead process
        }
        kobject_retain(&owner->kobj);
        spinlock_release_irqrestore(&owner->lock, owner_flags);
    }
    // Proceed with thread_table_lock and TID allocation...
```

**Regression test to prove the fix**: 
Create a process, immediately call `process_exit()`, and then attempt to call `thread_create()`. Assert that `thread_create()` returns `NULL`.

---

### ISSUE 2: Process object leak on Thread abort (MEDIUM)

**Exact file**: `kernel/core/thread.c`  
**Relevant function**: `thread_destroy_callback()`  

**Why it is incorrect**: 
The `thread_destroy_callback()` destructor clears the TID but fails to release the `thread->owner` process reference. Normally, `thread_exit()` safely releases this reference. However, if a thread object is destroyed due to an initialization abort (where the caller drops the refcount via `kobject_release()` without calling `thread_exit()`), the process reference is permanently leaked.

**Concrete failure scenario**: 
`thread_create()` succeeds, incrementing the process refcount. A subsequent initialization step (e.g., allocating a kernel stack in Phase 26) fails. The kernel calls `kobject_release(&thread->kobj)` to abort the thread creation. The thread's refcount hits 0, invoking `thread_destroy_callback()`. The callback clears the TID but ignores `thread->owner`. The parent process object can now never be destroyed because its refcount will never reach zero.

**Violation**: 
Violates Phase 19/20 object lifetime semantics (destructors must release all owned resources).

**Exact recommended fix**: 
Add a fallback cleanup in `thread_destroy_callback()`:
```c
static void thread_destroy_callback(struct kobject* obj) {
    thread_t* thread = (thread_t*)obj;
    
    // Safely drop process reference if thread_exit was bypassed
    if (thread->owner) {
        kobject_release(&thread->owner->kobj);
        thread->owner = NULL;
    }

    uint64_t flags = rwlock_write_acquire_irqsave(&thread_table_lock);
    thread->tid = 0; // Marks slot as free
    rwlock_write_release_irqrestore(&thread_table_lock, flags);
}
```

**Regression test to prove the fix**: 
Create a process (refcount = 1). Create a thread (process refcount = 2). Drop the caller's thread reference directly via `kobject_release` without calling `thread_exit()`. Assert that the process refcount correctly returns to 1.

---

### Audit Conclusions on Remaining Claims
- **64-bit TID allocator**: Verified safe. Increments monotonically under a rwlock, preventing truncation and race conditions.
- **Thread/Object Lifetime**: Verified safe except for Issue 2. Destructor runs exactly once, and lookup correctly uses `kobject_try_retain()` to prevent resurrection races.
- **Thread-Local Storage**: Verified safe. `tls_base` is structurally adequate as a 64-bit field for x86_64 FS/GS bases.
- **Scope**: Verified safe. No Phase 26 context switching or register state logic was prematurely introduced.

**Action Taken**: 
A temporary regression test `thread_test_execute` was written and executed successfully, validating:
1. Dead processes reject thread creation and do not leak references.
2. A race between 1 process_exit (BSP) and 3 thread_create (AP) ends with 0 leaked references and correct terminal process state.
3. If thread_create aborts via `kobject_release()` without calling `thread_exit()`, the process reference is safely recovered and returned to 1.
4. Normal creation and normal `thread_exit` still result in exactly correct refcount tracking.

The regression test passed successfully. After verification, `thread_test.c` was deleted, test hooks were removed from `smp.c` and `build.sh`, and a completely clean un-instrumented production build was successfully generated and booted.

**Action Required**: Proceed to Phase 26.
