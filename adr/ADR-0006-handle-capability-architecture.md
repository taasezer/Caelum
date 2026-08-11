# ADR 0006: Handle & Capability Architecture

## Status
Accepted (Phase 21)

## Context
Phase 21 requires defining the Handle and Capability Architecture for Caelum. Handles are the exclusive mechanism through which userspace and disparate kernel subsystems interact with kernel objects. This isolates raw memory pointers, enforces access control (capabilities), and tracks resource usage safely.

## Decisions

### 1. Handle Representation
A handle is defined as a 32-bit opaque integer (`handle_t`). To prevent stale handle bugs (e.g., when a slot is freed and quickly reallocated), the handle is logically split into two components:
- **Index (16 bits)**: The slot in the handle table.
- **Generation (16 bits)**: A monotonic counter incremented every time the slot is reused.
This ensures that a handle `0x00010005` (generation 1, index 5) will not match `0x00020005` after the slot is freed and reallocated.

### 2. Capability Rights
Capabilities are represented as a bitmask of allowed operations. Supported rights include:
- `HANDLE_RIGHT_READ`
- `HANDLE_RIGHT_WRITE`
- `HANDLE_RIGHT_EXECUTE`
- `HANDLE_RIGHT_DUPLICATE`
- `HANDLE_RIGHT_TRANSFER`
- `HANDLE_RIGHT_CLOSE`

Operations on a handle explicitly validate the requested right against the bitmask before succeeding.

### 3. Handle Table Design
For Phase 21, the handle table is a statically bounded global array representing a single kernel-level table. (Process-specific handle tables are explicitly deferred to the process model phase).
Each slot contains:
- `struct kobject* obj`
- `uint32_t rights`
- `uint16_t generation`
- `bool valid`

### 4. Lookup Semantics & Object Lifetime Integration
When a handle is looked up, the system:
1. Validates the index bounds and generation match.
2. Validates the capability rights against the requested mask.
3. Attempts to acquire a reference using `kobject_try_retain(obj)`.
4. Returns the validated, retained object pointer, or `NULL` on failure.

Because `kobject_try_retain` is used while holding the table lock, the lookup successfully guards against resurrecting a dying object. The caller is responsible for eventually invoking `kobject_release()` on the returned object.

### 5. Duplication and Closure Semantics
- **Duplication**: A handle can be duplicated into a new handle table slot if it possesses `HANDLE_RIGHT_DUPLICATE`. The caller may optionally restrict the rights of the duplicated handle, but can never elevate them. Duplication increments the underlying kobject's reference count.
- **Close**: Closing a handle requires `HANDLE_RIGHT_CLOSE`. The slot is marked invalid, its generation is incremented, and the underlying kobject's reference count is decremented via `kobject_release`.

### 6. SMP Synchronization
The entire handle table is protected by a global spinlock. This is sufficient for Phase 21 to prove correctness under concurrent conditions. Advanced per-process lock-free tables or sharded locks are deferred to a later optimization phase.

## Consequences
- **Positive**: Strict isolation of raw pointers, zero risk of stale handle reuse, capability-based security, and flawless integration with Phase 20's lifetime model.
- **Negative**: A global lock on the handle table will become a contention point in high-core-count scenarios when numerous processes are active, necessitating future lock-free refactoring.
