# Phase 44: Asynchronous I/O Model

## 1. Objective
The objective of Phase 44 is to establish a coherent, scalable, and secure Asynchronous I/O Model for the Caelum operating system. This phase defines the architectural blueprint that future hardware subsystems (storage, network, timers) will utilize to expose non-blocking, multiplexed I/O to userspace.

## 2. Dependencies Inspected
- Reviewed `PHASES.md`, `REQUIREMENTS.md`, and `NON_GOALS.md`.
- Analyzed existing VMO and IPC mechanisms from Phase 41-43.
- Verified Phase 43 test cleanup: `shm_test.c`, `shm_test_user.S`, and `SYS_TEST_DONE` were confirmed successfully removed from the current production source tree.

## 3. Asynchronous I/O Definition
In Caelum, "Asynchronous I/O" strictly means the decoupling of operation submission from operation completion. Userspace submits a request and the syscall returns immediately. The operation is processed in the background, and the kernel deposits a completion record into a dedicated queue when finished.

## 4. Alternatives Evaluated
- **io_uring style lock-free rings:** High throughput but introduces severe security and SMP complexity for a V1 model.
- **IPC Delivery:** Rejected due to the overhead of dynamic allocation and structural mismatch with high-frequency I/O completions.
- **Handle-per-request:** Rejected due to unacceptable capability table bloat.

## 5. Selected Architecture: Kernel-Object Completion Queues
Caelum will use a **Kernel-Object Completion Queue** model.
The core primitive is the `AsyncContext`, a bounded, capability-protected kernel object. It acts as a dedicated FIFO queue for small, fixed-size `async_completion` records. This provides safety, predictable backpressure, and avoids capability table bloat.

### 5.1 Request Identity
Requests are identified internally by a **kernel-generated, generation-safe 64-bit `request_id`**, which is returned synchronously from `sys_async_submit`. This prevents malicious cookie collisions, ABA request reuse, and unauthorized cancellations. Userspace also provides a 64-bit opaque `user_cookie`, which the kernel simply echoes back in the completion record for userspace tracking.

### 5.2 Request State Machine & Atomicity
```text
NEW (Userspace prep)
  ↓
SUBMITTED (In kernel queue / device)
  ↓
IN_PROGRESS (Hardware processing)
  ↓
COMPLETING (Atomic transition lock)
  ↓
COMPLETED (Result in AsyncContext, terminal)
```
Cancellation triggers a forced transition towards `COMPLETING` with an `ERR_CANCELLED` status. A request cannot be both cancelled and successfully completed. Exactly one terminal completion record is guaranteed.

### 5.3 Cancellation Semantics & Authority
Userspace issues a cancellation request via `sys_async_cancel(target_handle, request_id)`. The operation requires `HANDLE_RIGHT_WRITE` on the target/context. The cancellation path atomically races against hardware completion. If cancellation wins, the record reports `ERR_CANCELLED`. If hardware completes first, the record reports the actual result. It is impossible to receive both.

### 5.4 Polling and Notification Model
- **Polling:** Userspace can invoke a non-blocking `sys_async_dequeue` to pull available completions from the `AsyncContext`. Dequeue semantics are MPMC exactly-once.
- **Waitability:** Deferred entirely to Phase 45+ scheduler infrastructure.

### 5.5 Buffer Lifetime vs Physical Pinning
To support zero-copy DMA, the underlying **VMO** is retained by the kernel while the operation is pending, preventing the object itself from being freed even if the submitting process exits. However, for true DMA operations, retaining the VMO is insufficient; future device implementations must explicitly **pin the physical frames** (e.g., locking the frames in the PMM to prevent swapping or migration) before configuring hardware.

### 5.6 Process and Thread Exit
Async operations are bound to the `request_id` and `AsyncContext`, not the submitting thread.
If a process exits, the process's handles are closed, dropping references to the `AsyncContext`. Pending hardware requests continue execution until they complete or are explicitly cancelled. The `AsyncContext` memory persists in the kernel until the final hardware request releases its reference, safely absorbing the orphaned completion records before destruction. Process exit does NOT guarantee synchronous hardware cancellation.

### 5.7 Capability Rights
`AsyncContext` is a standard `kobject`. Capability rights will govern:
- `HANDLE_RIGHT_WRITE`: Required to submit new requests and issue cancellations.
- `HANDLE_RIGHT_READ`: Required to dequeue completions.
These rights prevent unauthorized processes from injecting completions, cancelling other requests, or snooping on another process's I/O.

### 5.8 Backpressure & Queue Overflow
The `AsyncContext` queue has a fixed capacity. To prevent completion records from disappearing if the queue is full, **the kernel mathematically reserves a completion queue slot *during* submission**. If the queue has reached its maximum capacity of outstanding reservations, `sys_async_submit` fails synchronously with `ERR_QUEUE_FULL`. An accepted request is guaranteed a completion slot.

### 5.9 SMP and IRQ Model
The `AsyncContext` enqueue path (`async_complete_request`) is rigorously IRQ-safe. It uses `spinlock_acquire_irqsave` to disable local interrupts, preventing deadlocks when preempting IRQs attempt to acquire the lock. It performs zero allocations, zero blocking waits, and bounded O(1) list operations, ensuring device interrupt handlers can post completions safely.

## 6. Conceptual Interfaces
```c
struct async_completion {
    uint64_t user_cookie;
    int64_t  status;
    uint64_t bytes_transferred;
    uint64_t flags; // Reserved, currently 0
};

// Phase 45+ Future Syscalls
int64_t sys_async_create(handle_t* out_handle);
// Returns unique request_id > 0, or negative ERR_ value (e.g., ERR_QUEUE_FULL)
int64_t sys_async_submit(handle_t target, handle_t async_ctx, uint32_t opcode, void* buf, size_t len, uint64_t cookie);
int64_t sys_async_dequeue(handle_t async_ctx, struct async_completion* records, size_t max, uint64_t timeout);
int64_t sys_async_cancel(handle_t target, uint64_t request_id);
```

## 7. Explicit Deferrals (Phase 45+)
Phase 44 is an architectural definition phase. Implementation of the actual asynchronous storage drivers, network stacks, timer queues, POSIX `epoll`-style wait event loops, and lock-free shared memory rings are explicitly deferred to Phase 45 and beyond. 

## 8. Associated ADR
- `ADR-0017-async-io-architecture.md`

## 9. Verdict
**PASS**. The Asynchronous I/O architecture is clearly defined, safe, and ready to be consumed by future implementation phases.
