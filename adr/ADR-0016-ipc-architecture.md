# ADR 0016: IPC Architecture

## Status
Accepted (Phase 41)

## Context
Phase 41 requires defining the primary Inter-Process Communication (IPC) architecture for Caelum. As a capability-based operating system utilizing integer handles to mediate access to kernel objects (ADR-0004, ADR-0006), the IPC mechanism must preserve strict memory isolation, facilitate capability transfer, and avoid global namespace vulnerabilities.

## Alternatives Considered

### 1. Pure Message Passing (PID-based)
Processes send messages directly to a global Process ID (PID) or Thread ID (TID).
- **Pros:** Fast, minimal state.
- **Cons:** Violates capability-based security. Any process guessing a PID can attempt to communicate with it unless complex access control lists (ACLs) are layered on top. Difficult to handle capability delegation securely.

### 2. Ports (Many-to-One)
A single receiving object (Port) that multiple senders can hold rights to.
- **Pros:** Excellent for modeling traditional client-server relationships where one server handles many anonymous clients.
- **Cons:** Makes it difficult to track specific peer liveness. Bidirectional communication requires the client to explicitly create a reply port and transfer it to the server in the initial message.

### 3. Channel / Endpoint Pairs
A bidirectional communication primitive consisting of two entangled endpoints created simultaneously. 
- **Pros:** Fits the handle architecture natively. An endpoint handle *is* the capability to communicate. Peer liveness is explicit (if one endpoint closes, the other is notified). Bidirectional communication is built-in.
- **Cons:** Requires a dedicated queue for each direction.

### 4. Shared Memory
Mapping identical physical pages into multiple virtual address spaces.
- **Pros:** Zero-copy throughput.
- **Cons:** Lacks synchronization. Massive security surface. Deferred to Phase 43.

## Decision
We select **Channel / Endpoint Pairs** as the primary IPC architecture for Caelum.

1. **Endpoint Model:** A Channel consists of two identical `ipc_endpoint` objects created simultaneously. They are linked to each other as peers.
2. **Handle Integration:** Each endpoint is a standard kernel object (`kobject`) managed by the handle table. Process A receives a handle to Endpoint 0, and Process B receives a handle to Endpoint 1.
3. **Queue Model:** Each endpoint possesses a bounded message queue. Writing to Endpoint 0 enqueues a message on Endpoint 1's queue, and vice-versa.
4. **Capability Transfer:** Messages may contain both inline byte data and out-of-line kernel handles. When a message containing handles is written, the kernel removes/duplicates the handles from the sender's handle table and stores the underlying `kobject` references in the message. When the receiver reads the message, the kernel allocates new handles in the receiver's handle table pointing to those objects.

## Architectural Contracts (Phase 42 Boundaries)

### 1. The IPC Message
A message consists of:
- Payload size (bytes).
- Handle count.
- Inline byte buffer.
- Array of transferred object references.

### 2. Handle Transfer Semantics
Handle transfer must be atomic.
- **Send:** The kernel must lock the sender's handle table, validate the handles, acquire references to the underlying `kobject`s, and then enqueue the message. If the queue is full, all references must be released, and the sender's handle table remains unmodified.
- **Receive:** The kernel must lock the receiver's handle table, allocate sufficient free slots, insert the transferred `kobject`s, and return the new handles to userspace. If the receiver's handle table lacks capacity, the message is dropped, and the underlying `kobject` references are released (decrementing their refcounts).

### 3. Security Boundaries & Backpressure
- **Bounded Queues:** Each endpoint queue must have a strict upper limit on message count and total byte size to prevent a malicious sender from exhausting kernel heap memory.
- **Full Queue Behavior:** If a queue is full, the sender must receive a specific error (e.g., `ERR_WOULD_BLOCK`) to enforce backpressure. The sender can then yield or wait.
- **Message Size Limits:** Maximum payload size and maximum handle count per message must be rigidly defined in Phase 42 to prevent integer overflow during allocation.

### 4. Lifetime and Peer Closure
- An `ipc_endpoint` remains alive as long as its refcount > 0 (held by a handle or a queued message) OR its peer is still alive.
- When an endpoint is closed (all user handles released), its peer transitions to a `PEER_CLOSED` state. 
- If Endpoint A is closed while Endpoint B still has unread messages in its queue sent by A, Endpoint B may continue to read those messages. Only when B's queue is empty and A is closed does B return `ERR_PEER_CLOSED` on receive.
- If Endpoint B is closed while it has unread messages, those messages are destroyed. Any `kobject` references embedded in those unread messages must be safely released (`kobject_release`), potentially triggering the destruction of those transferred objects.

## SMP & Synchronization Model
- Each `ipc_endpoint` requires a localized spinlock protecting its message queue and state flags.
- To avoid deadlock when both endpoints interact simultaneously (e.g., simultaneous closure), a strict lock ordering must be enforced. Since endpoints are created in pairs, one is designated endpoint 0 and the other endpoint 1. Locks must always be acquired in the order of Endpoint 0, then Endpoint 1, regardless of which endpoint initiated the operation.

## Consequences
- **Positive:** Robust capability delegation, implicit capability security without global namespaces, explicit peer liveness tracking.
- **Negative:** Channel pairs require two kernel objects per connection. Request/reply patterns require allocating two handles even if the reply direction is rarely used.
- **Future:** This architecture natively supports future asynchronous I/O (epoll/kqueue equivalents) because endpoints can simply signal a state change when their queue transitions from empty to non-empty.
