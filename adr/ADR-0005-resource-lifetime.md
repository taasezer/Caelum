# ADR 0005: Resource Lifetime & Atomic Memory Ordering

## Status
Accepted (Phase 20)

## Context
Phase 20 requires establishing the lifecycle state machine for Kernel Objects (`struct kobject`). Because Caelum operates in an SMP environment (established in Phase 18), object reference counts must be rigorously protected against race conditions, use-after-free vulnerabilities, double-destructions, and resurrecting dead objects from a zero reference count.

## Decision
We implement an atomic reference-counting model with strict memory ordering guarantees, modeled after the semantics of C++'s `std::shared_ptr` and Rust's `Arc`.

### 1. The Retain Operation (`kobject_retain`)
When a thread already holds a valid reference to an object, it may duplicate that reference by invoking `kobject_retain`.
- **Memory Ordering**: `__ATOMIC_RELAXED`.
- **Justification**: Since the calling thread is guaranteed to keep the object alive through its existing reference, no synchronization is needed to prevent concurrent destruction. We merely need the increment to be atomic.

### 2. The Safe Retain Operation (`kobject_try_retain`)
When retrieving an object from a handle table or a weak reference context, there is a race condition where another CPU might simultaneously drop the final reference and initiate destruction.
- **Mechanism**: A Compare-And-Swap (CAS) loop that reads the current reference count. If the count is 0, the operation fails and returns `false`, preventing resurrection. If the count is > 0, it attempts to atomically swap to `count + 1`.
- **Memory Ordering**: `__ATOMIC_RELAXED` on success, `__ATOMIC_RELAXED` on failure.
- **Justification**: Prevents the critical "resurrection" bug where an object is retained just as its memory is being reclaimed.

### 3. The Release Operation (`kobject_release`)
When dropping a reference, the thread decrements the count.
- **Memory Ordering**: `__ATOMIC_RELEASE`.
- **Justification**: The `RELEASE` ordering guarantees that any memory writes made by this CPU to the object's contents are globally visible *before* the reference count drops.

### 4. Zero-Transition and Destruction
When `kobject_release` decrements the reference count from `1` to `0`, the object is dead.
- **Mechanism**: The CPU that observes the transition to `0` issues an `__atomic_thread_fence(__ATOMIC_ACQUIRE)`, and then invokes the `kobject->destroy(kobject)` callback.
- **Justification**: The `ACQUIRE` fence pairs with the `RELEASE` operations of all other CPUs that previously dropped their references. This guarantees the destroying CPU sees all prior state changes made by other CPUs before tearing down the object, preventing data races during the destructor. The `destroy` callback allows polymorphic destruction without exposing specific subsystems (like processes or files) to the core object model.

## Consequences
- **Positive**: Complete safety against double-frees, memory races during destruction, and resurrection from zero. The memory ordering is formally correct and minimizes overhead by using `RELAXED` where possible and `RELEASE`/`ACQUIRE` only when dropping references.
- **Negative**: C lacks a borrow checker, so developers must still manually ensure that `kobject_release` is called exactly once for every owned reference, and that no raw pointers are dereferenced after release.
