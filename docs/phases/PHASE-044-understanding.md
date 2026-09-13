# Phase 44: Asynchronous I/O Model - Understanding

## 1. Scope
The scope of Phase 44, as defined by `Phases.md`, is to investigate and establish the core asynchronous I/O model for Caelum. This involves evaluating completion queues, event loops, async syscalls, cancellation, polling, and notification mechanisms. 

Importantly, Phase 44 is an architectural investigation phase. Its objective is to **define the model** that future subsystems (storage, network, devices, timers, etc.) will integrate against, without prematurely implementing those actual future subsystems.

## 2. Why Caelum Needs Asynchronous I/O
Synchronous I/O operations block the executing thread until completion, which fundamentally limits scalability. Modern high-performance applications (such as databases and web servers) must multiplex thousands of concurrent I/O operations without spawning a proportional number of expensive threads. Asynchronous I/O allows a single thread to submit multiple operations and reap completions dynamically as hardware resources finish them, maximizing throughput and minimizing context-switch overhead.

## 3. Relationships to Existing Subsystems
- **Synchronous Syscalls:** Async I/O is complementary to, but fundamentally distinct from, existing synchronous syscalls. Synchronous calls use the thread's execution context directly and return upon completion. Async calls decouple submission from completion.
- **IPC (Phase 41-42):** IPC handles control-plane message passing across address spaces. Async I/O might intersect if IPC endpoints emit events, or if completions are delivered via IPC, though treating IPC as a data-plane bulk delivery mechanism may be suboptimal.
- **Shared Memory (Phase 43):** High-performance async I/O will likely rely on shared memory (VMOs) to implement zero-copy I/O buffers and potentially shared submission/completion ring buffers, minimizing syscall overhead.
- **Threads (Phase 25):** The model must support decoupling I/O completion from the specific thread that submitted the request. Threads must be able to exit without crashing pending I/O, meaning I/O must be process-scoped or explicitly managed by an async context object.
- **Future Scheduling/Event Loops (Phase 45+):** The async I/O completion mechanism forms the lowest-level primitive for a future scheduler or userspace event loop.

## 4. Fundamental Requirements
- **Completion Model:** The architecture must define how the kernel signals to userspace that an operation has finished (e.g., ring buffers, completion objects, IPC).
- **Cancellation:** The architecture must handle the non-trivial state machine of attempting to cancel a pending asynchronous operation, ensuring that an operation terminates in exactly one terminal state (`CANCELLED` or `COMPLETED`), resolved atomically via a `COMPLETING` transition.
- **Request Identity:** The kernel must assign and return a unique, generation-safe `request_id` to prevent malicious or accidental collision of userspace cookies during cancellation, while still echoing the user's cookie back in the completion record.
- **Queue Overflow & Backpressure:** The kernel MUST reserve a completion queue slot *before* accepting a submission. An accepted request must never silently drop its completion.
- **Buffer Lifetime vs Physical Pinning:** Relying on VMO object retention guarantees memory object safety, but does not natively prevent page swapping or migration. True zero-copy DMA requires explicit physical frame pinning mechanisms beyond simple VMO reference counting.
- **Polling vs Notifications:** Userspace must be able to both nonblockingly poll for completed work and block (wait) until work completes, without wasting CPU cycles.
- **Security:** Process isolation must be maintained. Capability rights (`RIGHT_WRITE` to submit/cancel, `RIGHT_READ` to dequeue) protect operations.
- **SMP/Concurrency:** The model must be safe for multi-core concurrent submission and completion, considering cache locality and lock contention. It must be strictly IRQ-safe (no allocations, no sleeping locks, disabling local IRQs).
- **Failure Modes:** Explicit distinction between submission errors (e.g., `ERR_QUEUE_FULL`, `ERR_INVALID_HANDLE`) and operation errors (e.g., device timeout).

## 5. Explicit Phase 45+ Boundaries
Phase 44 will **not** implement:
- Actual device drivers, network stacks, or file systems.
- POSIX interfaces like `epoll` or `select`.
- Advanced kernel schedulers.
- Thread blocking/waiting queues (unless already present).

Phase 44 provides the conceptual architecture, data structures, and state machines for Async I/O. Future phases (45+) will consume this architecture.
