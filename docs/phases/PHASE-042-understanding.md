# Phase 42: IPC Implementation Understanding

## 1. Scope
Phase 42 is the concrete implementation of the Channel / Endpoint Pair IPC architecture selected in Phase 41 (ADR-0016). It involves creating kernel objects for the endpoints, defining bounded queues, building atomic capability (handle) transfer logic, and exposing this functionality to userspace via system calls.

**In Scope:**
- `ipc_endpoint` kernel objects, integrating with `kobject`.
- Endpoint creation, sending, receiving, and peer-closing semantics.
- Bounded message queues (byte and message count limits).
- Handle transfer with transactional rollback on failure.
- `sys_ipc_create`, `sys_ipc_send`, `sys_ipc_recv` syscalls.
- SMP synchronization for IPC endpoints.
- Error/failure handling (`ERR_WOULD_BLOCK`, `ERR_PEER_CLOSED`).

**Explicitly Out of Scope:**
- Shared Memory (Phase 43).
- Epoll/waitqueue async I/O integration.
- Scheduler blocking logic (IPC queues return `ERR_WOULD_BLOCK` on full/empty instead).

## 2. Architecture & Design

### Endpoint Object Model
According to ADR-0016, a channel consists of two entangled `ipc_endpoint` objects. To avoid reference cycle leaks (where A holds a ref on B, and B holds a ref on A), we will use a shared `ipc_channel` core object.
- **ipc_endpoint (kobject)**: Represents one side. Holds a pointer to the shared `ipc_channel` and an endpoint index (0 or 1).
- **ipc_channel**: Contains the actual directional message queues and the peer liveness state. It is freed when both endpoints are destroyed.

### Message & Queue Model
- Queue limits: Maximum 64 messages per endpoint, or 64KB total payload size, whichever is hit first.
- Messages are allocated dynamically from the kernel heap (`kmalloc`).
- Max payload size per message: 4KB. Max handles per message: 16.

### Synchronization
- The `ipc_channel` contains a single spinlock that protects BOTH queues (0->1 and 1->0). This simplifies SMP logic: we just lock the shared channel rather than establishing complex lock ordering between two separate endpoint locks. This prevents AB-BA deadlocks inherently.

### Handle Transfer Model
- Sender: Passes a list of handles. We lock the sender's handle table, validate `HANDLE_RIGHT_TRANSFER`, resolve the underlying `kobjects`, and `kobject_retain` them. If successful, we embed these pointers into the `ipc_message`.
- Receiver: Reads a message. If it contains handles, we lock the receiver's handle table, allocate slots, and insert the `kobjects`. If the handle table is full, the message is dropped and the `kobjects` are released.

### Syscall Boundaries & User Validation
- All userspace pointers passed to `sys_ipc_*` must be strictly bounds-checked using `validate_user_pointer()`.
- Malformed inputs must yield `ERR_INVALID_ARGUMENT`, not panics.

## 3. Failure Behavior
- **Queue Full**: Returns `ERR_WOULD_BLOCK`. Handles are NOT transferred (transaction aborted).
- **Queue Empty**: Returns `ERR_WOULD_BLOCK`.
- **Peer Closed**: If sending, returns `ERR_PEER_CLOSED`. If receiving and the queue is empty, returns `ERR_PEER_CLOSED`.
- **Invalid Handle / Rights**: `ERR_ACCESS_DENIED`.
- **Memory Failure**: `ERR_NO_MEMORY`. Rollbacks happen cleanly.

## 4. Phase 43 Boundary
Phase 42 handles generic `kobject` transfer. Phase 43 will reuse this to transfer `KOBJECT_SHARED_MEMORY` handles without requiring any IPC redesign.
