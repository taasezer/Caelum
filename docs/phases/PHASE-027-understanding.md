# PHASE 27 — Userspace ABI Understanding

## Objective
Establish the foundational contract and mechanism for userspace-to-kernel communication. This involves defining the calling convention, register usage, data structure layout rules, and implementing the secure `syscall` / `sysret` hardware transition on x86_64.

## Requirements Extracted from PHASES.md
Define and implement:
- calling convention
- register usage
- syscall entry
- syscall return
- ABI versioning
- structure layout
- alignment
- compatibility strategy

## Dependencies
- **Phase 26 (Context Switching):** Relies on `current_thread` and `cpu_local_data` to locate the kernel stack upon entering from userspace.
- **Phase 15/18 (CPU & SMP Init):** Requires extending per-CPU initialization to configure the `STAR`, `LSTAR`, and `FMASK` Model-Specific Registers (MSRs) enabling the `syscall` instruction.
- **Phase 24 (Process Model):** Requires a valid process address space with `USER` accessible pages to actually test the transition.

## Architecture & Interfaces
### Calling Convention
- Userspace to Kernel boundary will follow a derived System V AMD64 ABI convention.
- **Syscall Register Mapping:**
  - `rax`: Syscall Number / Return Value
  - `rdi`, `rsi`, `rdx`, `r10`, `r8`, `r9`: Arguments 1 through 6. (Note: `rcx` is clobbered by the `syscall` instruction, hence `r10` is used for the 4th argument).
  - `rcx`: Stores userspace `RIP` automatically by hardware.
  - `r11`: Stores userspace `RFLAGS` automatically by hardware.
- Clobber rules: The kernel must preserve all other general-purpose registers across a syscall.

### Syscall Entry / Return (x86_64)
- **Entry:** Executing `syscall` in Ring 3 jumps to `MSR_LSTAR` (Ring 0). The handler must use `swapgs` to access `cpu_local_data`, retrieve the thread's `kernel_stack`, save the userspace context (including `rsp`), and transition to C.
- **Return:** The kernel restores the userspace context, executes `swapgs`, and issues `sysretq` to return to Ring 3.

### ABI Definitions
- **Versioning:** Syscall interface versioning is strictly additive. Deprecated syscalls will return `ENOSYS`.
- **Layout & Alignment:** All ABI structures passed by reference must be explicitly sized (e.g., `uint64_t`) and naturally aligned to avoid 32-bit/64-bit translation ambiguities.
- **Compatibility:** Not strictly POSIX-compliant at the raw syscall layer, but designed to easily support a POSIX translation layer in libc.

## Explicit Non-Goals
- Defining the actual system calls (e.g., `open`, `read`, `fork`). This is Phase 28.
- ELF loading or actual userspace process execution. We will only test raw Ring 3 transitions.
- Signal handling or complex asynchronous userspace upcalls.

## Failure Scenarios & Security Considerations
- **`swapgs` vulnerabilities:** Failing to execute `swapgs` on entry or executing it twice leads to critical kernel memory corruption or crash.
- **Kernel Stack Isolation:** The `syscall` instruction does *not* automatically swap `RSP`. The kernel must securely swap from the untrusted userspace `RSP` to the trusted `kernel_stack` immediately upon entry.
- **RFLAGS Masking:** `MSR_FMASK` must explicitly mask interrupts (`IF`) upon `syscall` entry to prevent nesting before the kernel stack is established.
- **Information Leaks:** The `sysret` path must fully restore or zero registers to avoid leaking kernel pointers or data into Ring 3.

## Testing Strategy
1. **MSR Initialization Check:** Ensure `LSTAR`, `STAR`, and `FMASK` are correctly configured on the BSP and all APs during initialization.
2. **Ring 3 Transition Test:** 
   - Manually map a single executable page into a dummy process address space with `USER` privileges.
   - Inject a minimal assembly payload (`mov $42, %rax; syscall; jmp .`).
   - Use a synthesized `iretq` frame from a kernel thread to purposefully "return" into this Ring 3 payload.
3. **Syscall Reception:**
   - The kernel `syscall_entry` stub catches the transition, saves state, and routes to a basic C handler.
   - Validate that `rax` holds `42` and that `current_thread` context is correctly preserved.
   - Return safely back to the payload using `sysretq`.

## Exit Criteria
- [ ] Syscall MSRs (`LSTAR`, `STAR`, `FMASK`) configured for all CPUs.
- [ ] Safe `syscall_entry` and `sysret` assembly stubs implemented.
- [ ] Proper `swapgs` and `kernel_stack` switching established.
- [ ] Basic dummy syscall handler implemented to prove the transition.
- [ ] Test payload successfully drops to Ring 3 and executes a syscall back to Ring 0.
- [ ] Production build succeeds cleanly without persistent test artifacts.
