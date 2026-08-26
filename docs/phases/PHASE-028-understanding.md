# PHASE 28 — Syscall Architecture Understanding

## Objective
Establish the architectural framework for the Caelum system call interface. This phase defines how syscalls are organized, grouped, dispatched, and handled, acting as the bridge between the raw hardware transition (Phase 27) and the actual implementation of kernel services. The focus is on designing the syscall families and the central dispatcher, ensuring internal kernel details remain isolated from userspace.

## Requirements from PHASES.md
- Design syscall families: process, thread, memory, filesystem, device, IPC, network, time, synchronization, security, system information.
- Avoid exposing internal kernel implementation details.

## Dependencies
- **Phase 27 (Userspace ABI):** Relies on the `syscall_frame`, `syscall_handler` C entry point, register conventions, and `sysretq` return path established.
- **Phase 24 & 25 (Process & Thread Models):** Lifetimes and states will interact with foundational syscalls (e.g., exiting a thread).
- **Phase 20 (Error Handling):** Syscall returns must map internal kernel errors to standard ABI-compatible error codes (or negative return values).

## Architecture & Interfaces
### Syscall Grouping (Families)
To keep the ABI organized and extensible, syscall numbers will be structured hierarchically. The upper bits of `RAX` (or specific numerical ranges) will designate the "family", while the lower bits designate the specific call.
- **0x100:** Process (e.g., spawn, exit)
- **0x200:** Thread (e.g., yield, create)
- **0x300:** Memory (e.g., map, unmap)
- **0x400:** Filesystem (e.g., open, read, write)
- **0x500:** Device
- **0x600:** IPC
- **0x700:** Network
- **0x800:** Time
- **0x900:** Synchronization
- **0xA00:** Security
- **0xB00:** System Information

### Syscall Dispatcher
- `syscall.c` will host the central dispatcher.
- The dispatcher will look up the syscall number in a centralized table or use a switch/routing mechanism based on the family.
- Handlers will have a standard signature: `int64_t sys_name(uint64_t arg1, uint64_t arg2, uint64_t arg3, uint64_t arg4, uint64_t arg5, uint64_t arg6);`
- Return values will be placed into `frame->rax`. Errors will be represented as negative error codes following a defined POSIX-like convention (e.g., `-ENOSYS`, `-EINVAL`).

### Parameter Validation Boundaries
- The dispatcher or specific handlers must validate all userspace pointers using `is_user_pointer(ptr, size)` checks before reading or writing.
- Any attempt to access kernel memory (`>= 0xFFFF800000000000`) via a syscall argument must immediately return an error (e.g., `-EFAULT`) to prevent privilege escalation.

## Explicit Non-Goals
- Implementing the complete POSIX standard or every single syscall in every family.
- Implementing fully featured filesystems or networks. Phase 28 provides the *architecture* and *slots* for these, not the final backend code.
- Phase 29 (Syscall Stability & Versioning) is deferred.

## Interaction with Kernel Mechanisms
- **Context Switching:** A syscall (like `sys_yield`) may voluntarily call `thread_switch()`. The syscall frame and stack must remain valid across the switch.
- **Lifetimes:** A syscall (like `sys_exit`) will invoke `thread_exit()` and trigger process teardown. The dispatcher must safely handle the case where a syscall never returns to its caller.

## Security-Sensitive Boundaries
- **Pointer validation:** The most critical boundary. A missing check allows arbitrary kernel memory read/write.
- **Information Leaks:** Uninitialized kernel data copied to userspace buffers via syscalls.
- **Denial of Service:** Syscalls that allocate resources (handles, memory) without limits or sleep indefinitely without being interruptible.

## Testing Strategy
1. **Dispatcher Test:** Implement a safe, basic syscall (e.g., `sys_system_info` or `sys_yield`).
2. **Pointer Validation Test:** Pass a kernel pointer to a syscall and ensure it is rejected with `-EFAULT`.
3. **Invalid Syscall Test:** Call an undefined syscall number and verify it gracefully returns `-ENOSYS`.
4. **Execution Test:** Drop to Ring 3 (using the Phase 27 mechanism) and invoke multiple syscalls sequentially to verify stack stability and correct register return.

## Exit Criteria
- [ ] Syscall numbering scheme and families documented in `syscall.h`.
- [ ] Central dispatcher implemented in `syscall.c`.
- [ ] Secure pointer validation utility implemented.
- [ ] At least one or two foundational syscalls (e.g., yield, exit, info) implemented to prove the dispatch logic.
- [ ] Dummy Ring 3 payload executes syscalls, handles returns, and validates parameters correctly.
- [ ] Production build succeeds without temporary test payloads.
