# Phase 43 Understanding: Shared Memory

## Scope & Objective
Phase 43 introduces Shared Memory into Caelum. The primary goal is to allow multiple independent processes to map the exact same physical memory frames into their respective virtual address spaces. This enables high-throughput bulk data sharing, complementing the existing Phase 42 IPC which acts as the control plane (capability transport).

The implementation will build directly upon the existing `vmo_t` (Virtual Memory Object) and `vmm_map` infrastructure without creating redundant memory management systems.

## Shared Memory Object Representation
- **VMO Integration**: Shared memory will be represented natively by the existing `vmo_t` structure (`VMO_TYPE_ANON`). No parallel wrapper object is needed.
- **Sharing Mechanism**: When process A transfers a VMO handle to process B via IPC, both processes gain references to the exact same `vmo_t` object. When both map this VMO into their address spaces, they will share the exact same `vmo->frames[]`.
- **COW vs. Shared**: Genuine shared memory occurs when `vmo->parent == NULL` and multiple mappings point to the same VMO. Copy-on-Write (COW) only occurs via explicit `vmo_clone()` where a new VMO points to a parent VMO. Phase 43 shared memory will *not* trigger COW when written.

## Creation & API
Three new syscalls will be introduced under `SYSCALL_FAMILY_MEMORY`:
1. `SYS_VMO_CREATE`: Allocates a new `VMO_TYPE_ANON` with the requested size (page-aligned) and returns a handle to the calling process.
2. `SYS_VMO_MAP`: Maps an existing VMO handle into the calling process's address space at a dynamically selected or specified virtual address.
3. `SYS_VMM_UNMAP`: Unmaps a virtual address range.

## Mapping & Permissions
- **Capability Rights**: Handle rights dictate the maximum allowed mapping protections. A read-only handle cannot be used to create a writable mapping (`VM_PROT_WRITE`).
- **Mapping Protections**: Each mapping maintains its own protections (`vma_t->prot`). Process A can map the shared VMO as `READ | WRITE` while Process B maps it as `READ` only.
- **Validation**: All user-provided addresses and lengths will be validated against `VM_USER_SPACE_START/END` to prevent kernel mapping overlap and canonical hole violations.

## SMP Synchronization & Lazy Backing Race
- **The Race**: Currently, lazy materialization in `page_fault_handler` checks `curr->vmo->frames[idx] == 0` and allocates a frame while holding only the process-local `space->lock`. If two processes fault on the exact same shared VMO page simultaneously on different CPUs, both could allocate independent frames, leaking one and breaking the shared memory guarantee.
- **The Fix**: The pre-existing (but currently unused) `vmo->lock` will be utilized. During `page_fault_handler`, after determining a VMO frame needs allocation, `vmo->lock` will be acquired. A double-check of `vmo->frames[idx] == 0` will prevent the race, ensuring only one physical frame is materialized and shared globally. Lock ordering will be strictly `space->lock` -> `vmo->lock` to prevent deadlocks.

## Ownership & Lifetime
- **Reference Counting**: The `kobject` refcount dictates VMO lifetime. Handles and active `vma_t` mappings both hold references.
- **Process Exit**: When a process exits, its handles are closed and VMAs are unmapped, dropping references. If Process B retains a mapping, the VMO and its backing physical frames survive Process A's death.
- **Reclamation**: Only when the final handle is closed *and* the final mapping is unmapped will the refcount drop to 0, triggering physical frame reclamation (Phase 40 integration).

## IPC Capability Transfer
- VMO handles will be transferred via `SYS_IPC_SEND`. The capability transfer mechanism built in Phase 42 natively supports sending any valid `handle_t`, which includes the newly created VMO handles.

## Deferred Functionality (Phase 44+)
- **Asynchronous I/O**: Event loops, async syscalls, or completion queues are explicitly deferred.
- **Futexes/Events**: Cross-process thread synchronization primitives (e.g., futexes) are deferred. User-space must use basic atomics or spinlocks within the shared memory, or rely on Phase 42 IPC for blocking synchronization.
