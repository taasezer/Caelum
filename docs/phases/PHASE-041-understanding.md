# Phase 41: IPC Architecture Understanding

## 1. Context and Scope

Inter-Process Communication (IPC) is the mechanism by which isolated execution domains (processes) exchange data, synchronize, and delegate capabilities. Because Caelum enforces strict memory isolation and object capability-based security, a process cannot directly modify another process's state. IPC bridges this boundary securely.

**Scope of Phase 41:**
- Define the conceptual IPC primitives for Caelum.
- Determine the endpoint model (who sends, who receives).
- Define capability and handle transfer semantics through IPC.
- Establish the security and synchronization boundaries for IPC queues.
- Define performance and failure characteristics.
- Select the IPC architecture and draft the corresponding ADR.
- Establish architectural contracts for Phase 42.

**Explicitly Out of Scope for Phase 41:**
- Executable Phase 42 implementation (syscalls, working message queues).
- Shared memory implementation (Phase 43 boundary).
- Asynchronous runtime integration.
- Scheduler interactions beyond conceptual blocking.

## 2. Dependencies on Existing Kernel Abstractions

The IPC architecture must integrate flawlessly with the existing Caelum models:
- **Object Model (Phase 19/20):** IPC endpoints must be managed as `kobject`s with strict reference counting and lifecycle semantics.
- **Handle / Capability System (Phase 21):** Userspace must interact with IPC endpoints exclusively via handles. Transferring handles between processes via IPC messages is a foundational requirement for capability delegation.
- **Error Model (Phase 22):** Standardized handling of full queues, disconnected peers, and invalid transfers.
- **Process Model (Phase 24/25):** Interaction with process/thread exit semantics, including orphaning IPC endpoints and dropping unreceived messages.
- **VMM / Memory (Phase 35+):** Message allocation from the kernel heap, bounded buffer allocation, and avoidance of kernel memory exhaustion (DoS).

## 3. Alternative IPC Models

### A. Pure Message Passing (e.g., L4 / QNX)
- **Concept:** Synchronous, unbuffered or minimally buffered messages sent directly to a thread or process ID.
- **Pros:** Extremely fast, minimal kernel state.
- **Cons:** Coupling to global process IDs breaks capability-based isolation; synchronous delivery requires careful scheduler coordination and is prone to deadlocks.

### B. Channel / Endpoint Pairs (e.g., Fuchsia / Zircon)
- **Concept:** A bidirectional communication primitive consisting of two entangled endpoints. A message written to one endpoint is readable from the other.
- **Pros:** Perfectly fits handle-based capability models. Transferring one endpoint to a new process delegates communication rights cleanly.
- **Cons:** Requires managing kernel-side message queues and bounded buffering.

### C. Ports (e.g., Mach)
- **Concept:** Many-to-one unshielded queues where multiple senders hold send rights to a single receive port.
- **Pros:** Excellent for server architectures.
- **Cons:** Naming and capability transfer can become convoluted. Difficult to track peer liveness effectively compared to paired endpoints.

### D. Queues
- **Concept:** Explicit bounded producer/consumer buffers.
- **Pros:** Simple buffering semantics.
- **Cons:** Typically lacks bidirectional capability or handle transfer without complex layering.

### E. Shared Memory (Phase 43)
- **Concept:** Mapping the same physical frames into multiple virtual address spaces.
- **Pros:** Zero-copy throughput for large data.
- **Cons:** Lacks inherent synchronization; massive security surface. Must be complemented by a notification primitive. Deferred to Phase 43.

### F. Events / Signals
- **Concept:** 1-bit or small integer notifications.
- **Pros:** Ultra-lightweight.
- **Cons:** Cannot transfer capabilities or payloads. Useful as a complementary primitive, but insufficient as the primary IPC mechanism.

## 4. Requirements and Invariants

### Endpoint Model
- Must use Handle/Capability architecture (no global PID addressing).
- Must support discovering peer disconnection.

### Capability Transfer
- Crucial for microkernel-style delegation.
- Must support moving or duplicating a handle from the sender's handle table to the receiver's handle table via a message.
- Must be atomic: either the message is enqueued with capabilities, or it fails with no capability leakage.

### Concurrency and Blocking
- Multi-sender and multi-receiver concurrency on endpoints (if shared) must be lock-safe.
- Must define behavior for queue full (e.g., block vs `ERR_WOULD_BLOCK`).

### Security Boundaries
- **Queue Exhaustion (DoS):** IPC queues must be strictly bounded in terms of message count and byte size.
- **Handle Forgery:** Userspace cannot forge a capability during transfer; the kernel must validate the sender's rights.
- **Spoofing:** If channels are used, the receiver implicitly trusts the sender possessing the opposite endpoint.

## 5. Selection and Direction

Given the strict handle-based architecture already established in Caelum (ADR-0004, ADR-0006), **Option B: Channel / Endpoint Pairs** represents the most natural and secure fit. Channels inherently provide bidirectional communication, natural capability capability delegation (transferring a channel handle), and strict peer-lifetime semantics.

This choice will be formally documented in ADR-0016.
