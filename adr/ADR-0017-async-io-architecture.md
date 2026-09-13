# ADR 0017: Asynchronous I/O Architecture

## 1. Problem
Caelum requires an architectural foundation for high-performance, non-blocking asynchronous operations. Future subsystems—such as storage devices, networking stacks, and timers—must integrate into a unified asynchronous model that maximizes CPU utilization, avoids thread starvation, and safely respects process isolation and memory boundaries.

## 2. Requirements
- **Unified Model:** A single abstract completion model that any future asynchronous producer can target.
- **Process & Capability Safety:** Completions must be delivered securely only to authorized consumers.
- **Cancellation:** Guaranteed single terminal state (completed vs. cancelled).
- **Buffer Lifetime:** Zero-copy potential while preventing use-after-free (UAF) of pinned physical memory.
- **Scalability:** Must support SMP environments and future lock-free batching optimizations.
- **Backpressure:** Bounded consumption of kernel resources.

## 3. Alternatives Evaluated
1. **io_uring-style lock-free shared memory rings:** Extremely high performance, zero syscalls. However, implementing a fully secure lock-free ring early in Caelum's lifecycle introduces massive complexity and security risks.
2. **IPC-based completion delivery:** Reusing Phase 41/42 IPC messages. While simple, IPC messages are designed for general-purpose variable-length control plane communication. I/O completions are highly structured, small, and high-volume, making IPC queue allocations too slow.
3. **Handle-per-request:** Creating a new capability handle for every submitted operation. This was rejected due to catastrophic memory and handle table overhead.
4. **Kernel-object Completion Queues (Hybrid Model):** Creating a specific `AsyncContext` (Completion Queue) kernel object. Syscalls are used to submit requests and dequeue completions. The queue is bounded. This offers a safe, simple, and capability-integrated V1, with the architectural possibility of adding shared-memory mapping for ring buffers (io_uring style) in a future phase.

## 4. Selected Architecture
Caelum will use **Option 4: Kernel-Object Completion Queues**.

### 4.1 Async Context (`AsyncContext`)
- The `AsyncContext` is a first-class `kobject`.
- It acts as a bounded, multi-producer, multi-consumer FIFO queue of fixed-size completion records.
- Dequeue semantics are exactly-once. Multiple consumers pop records competitively.
- It is independently transferable across processes via IPC, governed by capability handles.

### 4.2 Request Identity & Submission
- **Kernel Request Identity:** `sys_async_submit` returns a unique, generation-safe 64-bit `request_id`. This internal ID prevents ABA problems, duplicate ID collisions, and unguessable cancellation attacks.
- **User Cookie:** Userspace also provides an opaque 64-bit `user_cookie`. The kernel ignores its contents and echoes it back in the completion record.
- **Submission API:** `request_id = sys_async_submit(target_handle, async_ctx_handle, opcode, buffer, size, user_cookie)`.
- **Descriptor Safety:** Userspace descriptors are copied into kernel space synchronously. The kernel never asynchronously trusts mutable control data. Payload buffers, however, are backed by VMOs and may be mutated concurrently by userspace (a userspace data race, not a kernel vulnerability).

### 4.3 Completion Queue Overflow & Backpressure
- **Strict Reservation:** To guarantee that an accepted request can never lose its completion, `sys_async_submit` mathematically reserves a completion queue slot before accepting the operation.
- If the `AsyncContext` has reached its maximum capacity of outstanding reservations, `sys_async_submit` fails synchronously with `ERR_QUEUE_FULL`.

### 4.4 Completion Record Model
```c
struct async_completion {
    uint64_t user_cookie;
    int64_t  status;         // ERR_OK, ERR_CANCELLED, specific errors...
    uint64_t bytes_transferred;
    uint64_t flags;          // Reserved, currently 0
};
```
No global completion ordering is guaranteed. Future devices may complete operations out of order.

### 4.5 Cancellation Semantics & State Machine
- **State Machine:** `NEW` → `SUBMITTED` → `IN_PROGRESS` → `COMPLETING` → `COMPLETED`.
- Userspace invokes `sys_async_cancel(target_handle, request_id)`.
- **Atomicity:** The architecture guarantees exactly ONE terminal transition to `COMPLETING`. If cancellation wins, the record reports `ERR_CANCELLED`. If hardware completes first, it reports the actual result. It is impossible to receive both.

### 4.6 Buffer Lifetime vs. Physical Pinning
- **VMO Lifetime:** The kernel retains a reference to the underlying VMO, ensuring the memory object itself outlives the submitting process if necessary.
- **Physical Pinning:** Retaining a VMO does not mean physical pages are resident or immutable. Hardware DMA operations require explicit physical page pinning (e.g., locking the physical frames in the PMM so they cannot be swapped or migrated). This architectural distinction ensures future DMA implementations safely lock pages.

### 4.7 Process and Thread Exit Model
- Async operations are decoupled from the thread. Thread exits do not affect them.
- `AsyncContext` lifetime is maintained by active requests (`kobject_retain`). If all userspace handles are closed (e.g., process exit), the context persists in the kernel until the final hardware request completes and releases its reference, safely writing to the orphaned queue which is later destroyed.
- Process exit does not guarantee synchronous hardware cancellation.

### 4.8 SMP, IRQ Safety, and Capability Rights
- **IRQ Safety:** The completion path (`async_complete_request`) is strictly IRQ-safe. It uses `spinlock_acquire_irqsave` (disabling local interrupts) to prevent deadlocks with preempting IRQs. It performs zero allocations and zero blocking waits.
- **Capability Rights:** `HANDLE_RIGHT_WRITE` is required to submit and cancel. `HANDLE_RIGHT_READ` is required to dequeue.
- **Future Optimizations:** The semantics allow a future `sys_async_map_ring` to expose the queues to userspace shared memory (Option 1) without redesigning the core request architecture.

## 5. Explicit Deferrals (Phase 45+)
This phase defines the *architecture*. It does **not** implement:
- Device drivers, storage stacks, or network stacks.
- Wait queues, POSIX `epoll` semantics, or blocking scheduler modifications (polling is non-blocking only for now).
- Lock-free userspace ring mappings.

## 6. Consequences
- **Positive:** Caelum has a clear, safe, and capability-integrated contract for all future asynchronous I/O.
- **Negative:** Initial implementations will require syscalls for submission and polling, though this can be evolved.
