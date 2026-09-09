# Phase 41: IPC Architecture Report

## 1. Objective and Scope
Phase 41 establishes the architectural foundation for Inter-Process Communication (IPC) in the Caelum OS. The goal was to select a primary IPC primitive that deeply integrates with the existing Handle and Capability architecture (ADR-0004, ADR-0006) and memory models without introducing vulnerabilities or global namespaces. Phase 41 explicitly deferred implementation (Phase 42) and dedicated shared memory subsystems (Phase 43).

## 2. Dependencies Inspected
- `PHASES.md`, `REQUIREMENTS.md`, `NON_GOALS.md`
- `ADR-0004-kernel-object-model.md`
- `ADR-0006-handle-capability-architecture.md`
- Core Caelum object model and synchronization limits.

## 3. Alternatives Evaluated
- **Pure Message Passing:** Synchronous messaging to global PIDs. Rejected due to capability security violations (PIDs are globally guessable).
- **Ports (Many-to-One):** Rejected as it complicates bidirectional communication (requires explicit reply-port transfers) and makes peer-liveness tracking difficult compared to channel pairs.
- **Shared Memory:** Deferred to Phase 43. Lacks inherent synchronization, making it unsuitable as the *primary* control-plane IPC mechanism.
- **Events/Signals:** Useful as a supplementary primitive but insufficient for capability transfer or variable-length payloads.

## 4. Selected Architecture: Channel / Endpoint Pairs
We selected **Channel / Endpoint Pairs** (documented in `ADR-0016-ipc-architecture.md`). 
- **Why it was selected:** A channel pair consists of two entangled `ipc_endpoint` kernel objects. This maps perfectly to the handle system: an endpoint handle *is* the unforgeable capability to communicate with the other side. Peer liveness is strictly deterministic.

## 5. Architectural Models

### Endpoint Model
Endpoints are anonymous kernel objects (`struct kobject`). They are created in pairs. Userspace receives a handle to one end, and can transfer the handle for the other end to a child or peer process.

### Message Model
A message consists of:
- Payload length (bytes)
- Handle count
- Inline data buffer
- Out-of-line array of transferred `kobject` references.

### Capability / Handle Transfer
Capability transfer is the defining security feature of microkernel-style IPC.
- Transferring a handle via a message involves the kernel looking up the sender's handle, validating its rights, acquiring a reference (`kobject_try_retain`), and embedding that reference directly into the message.
- Upon receipt, the receiver's handle table allocates a new slot, binding it to the transferred `kobject`, and exposing the new integer handle to the receiver.
- This transfer is atomic. If the receiver's handle table is full, the message is dropped, and the transferred objects' refcounts are decremented safely.

### Lifetime Model
- A channel endpoint lives as long as its refcount > 0. 
- If Endpoint A is closed, Endpoint B transitions to a `PEER_CLOSED` state. Endpoint B can still read already-queued messages from A, but cannot send new messages. Once B's queue is empty, subsequent reads return `ERR_PEER_CLOSED`.
- Unread messages in a closed endpoint's queue are dropped, and any `kobject`s embedded inside them are explicitly released (`kobject_release`).

### Queue and Backpressure Model
- Queues are strictly bounded in both message count and total byte size to prevent kernel heap exhaustion.
- When a sender attempts to write to a full queue, the operation will fail with `ERR_WOULD_BLOCK` (enforcing backpressure), rather than blocking indefinitely inside the kernel (which would require complex Phase 42 scheduler integration).

### SMP and Concurrency Model
- Each `ipc_endpoint` contains a localized spinlock protecting its message queue.
- To prevent AB-BA deadlocks during simultaneous operations (e.g., A closes while B sends), endpoints within a channel pair have a strict lock ordering. Endpoint 0's lock must always be acquired before Endpoint 1's lock.

### Failure Model
- **Queue Full:** Return `ERR_WOULD_BLOCK`.
- **Peer Closed:** Return `ERR_PEER_CLOSED`.
- **Handle Transfer Failure:** If the sender lacks `HANDLE_RIGHT_TRANSFER`, return `ERR_ACCESS_DENIED` and fail the send atomically.
- **Allocation Failure:** Return `ERR_NO_MEMORY` and rollback.

## 6. Implementation Boundaries

### Phase 42 (Implementation)
Phase 42 is responsible for implementing this architecture. The contract mandates:
- `sys_ipc_create(handle_t* out0, handle_t* out1)`
- `sys_ipc_send(handle_t ep, const void* buffer, size_t size, const handle_t* handles, size_t num_handles)`
- `sys_ipc_recv(handle_t ep, void* buffer, size_t* size, handle_t* handles, size_t* num_handles)`

Phase 42 must NOT implement shared memory or asynchronous I/O loops. It must strictly implement the bounded queue, capability transfer logic, and atomicity guarantees defined herein.

### Phase 43 (Shared Memory)
Phase 43 will implement the VMO-sharing mechanics. IPC endpoints will be used to pass VMO handles between processes, establishing the control-plane necessary to coordinate the Phase 43 data-plane.

## 7. Status and Conclusion
The Phase 41 IPC Architecture is fully defined. Security, concurrency, capability transfer, and failure modes have been rigorously evaluated and addressed.
**Phase 41 PASS.**
