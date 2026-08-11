# PHASE 22 — Kernel Error Model (Understanding)

## Objective
Establish a unified error handling model for the Caelum kernel. This model standardizes how errors are represented, propagated, and resolved across kernel and userspace boundaries, and formalizes the mechanisms for handling fatal system panics and recoverable failures.

## Scope
The scope encompasses defining standard error codes, creating rich error representations (error objects), defining the panic mechanism (halting the system safely), and implementing macros/functions for recoverable versus fatal assertions.

## Requirements Extracted from PHASES.md
- kernel errors
- userspace errors
- error numbers
- error objects
- panic conditions
- recoverable failures
- fatal failures

## Relevant Existing Architectural Decisions
- The kernel uses C as the primary implementation language (ADR-0002).
- Interactions with objects occur via opaque handles (ADR-0006).

## Current Implementation State Entering Phase 22
- The kernel currently halts using `__builtin_ia32_pause()` within an infinite loop upon test failures.
- No formal `ASSERT` macros exist.
- No standard error code definitions exist; functions simply return `NULL`, `false`, or `HANDLE_INVALID`.

## Dependencies
- Must integrate with `kernel_print` (or the VGA/serial drivers) to ensure panic messages are visible.
- Must coordinate with SMP (halting a panicking CPU requires halting other CPUs eventually, though a basic `cli; hlt` loop suffices for Phase 22).

## Proposed Technical Approach
1. **Error Numbers**: Define `typedef int32_t err_t;` where `>= 0` is success and `< 0` is an error code. Define standard POSIX-like error codes mapped to negative integers (e.g., `ERR_INVALID_ARGS = -1`, `ERR_NO_MEMORY = -2`, `ERR_NO_RIGHTS = -3`, etc.).
2. **Error Objects**: Define `struct kerror_obj` to optionally encapsulate a numeric code with a contextual string/file/line for rich debugging.
3. **Panic Conditions**: Implement `kernel_panic(const char* msg, const char* file, int line)`. This function will disable interrupts (`cli`), print the fatal message, and permanently halt the CPU. (Cross-CPU NMI shootdown is out of scope until advanced SMP/Interrupt management, but local halt is required).
4. **Assertions**: Create `ASSERT(condition)` for fatal failures (calls `kernel_panic`) and `EXPECT(condition)` or error-returning patterns for recoverable failures.

## Files Expected to be Created/Modified
- `kernel/include/error.h` (NEW)
- `kernel/core/error.c` (NEW)
- `kernel/core/panic.c` (NEW)
- `kernel/core/error_test.c` (NEW - temporary test harness)
- `adr/ADR-0007-kernel-error-model.md` (NEW)
- `build.sh` (Modified to compile new files)
- `kernel/arch/x86_64/smp.c` (Modified to execute error tests)

## Explicit Scope Lock / What Must NOT be Implemented
- Stack unwinding or C++-style exceptions.
- Complex NMI-based SMP cross-core panic shootdowns (deferred to advanced interrupt management).
- Userspace `errno` implementations (userspace does not exist yet). The error codes defined here will serve as the *bridge* to userspace.

## Testing Strategy
- Create a temporary `error_test.c` to:
  - Verify error code propagation and equality.
  - Verify error object population.
  - Deliberately trigger a `kernel_panic` as the final act of the boot process and verify the panic message appears in the QEMU serial output.

## Failure Conditions
- The panic mechanism fails to output text or fails to halt the CPU.
- Error codes overlap or collide.

## Exit Criteria
- Standard error numbers defined and documented.
- `kernel_panic` implemented and proven to halt the CPU.
- `ASSERT` macros implemented.
- Error object representation defined.
- Phase 22 ADR created.
- Temporary test harness proves functionality, is removed, and a final clean boot succeeds.

## Architectural Risks
- Defining error codes too rigidly might conflict with standard POSIX headers later. We will namespace our errors (`ERR_*`) to avoid collisions with standard `E*` macros if a libc is ported.

## Unresolved Decisions
- None identified; the requirements are straightforward for a C kernel environment.
