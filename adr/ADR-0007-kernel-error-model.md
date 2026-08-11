# ADR 0007: Kernel Error Model

## Status
Accepted (Phase 22)

## Context
Phase 22 requires standardizing how the kernel handles errors, failures, and panics. Previously, functions indicated failure by returning `NULL`, `false`, or `HANDLE_INVALID`. This approach is insufficient for distinguishing failure reasons (e.g., "Out of Memory" vs. "Permission Denied") and lacks a mechanism for safely halting the system on catastrophic failures.

## Decisions

### 1. Error Numbers (`err_t`)
The system will use a unified `err_t` type (mapped to `int32_t`) for standard error codes.
- `0` (`ERR_OK`) indicates success.
- Negative values (e.g., `-1`, `-2`) indicate specific error conditions.
- Positive values are reserved for functions that return a size, handle, or index upon success (allowing standard `if (res < 0)` checks).

The core set of error codes will be prefixed with `ERR_` to avoid conflicts with future libc `E*` macros (e.g., `EACCES`, `ENOMEM`).

### 2. Error Objects (`struct kerror`)
While integer error codes are sufficient for fast-path checks, rich error objects are necessary for contextual debugging. We define `struct kerror`:
```c
struct kerror {
    err_t code;
    const char* message;
    const char* file;
    int line;
};
```
This encapsulates the exact failure point, providing an extended representation without relying on dynamic memory allocation (the struct can be returned by value or passed by reference on the stack).

### 3. Assertions and Recoverability
- **Recoverable Failures**: Dealt with strictly through `err_t` return values and explicit `if (err != ERR_OK)` control flow.
- **Fatal Failures**: Assertions (`ASSERT(condition)`) will be used to enforce invariants. If an invariant is violated, the system cannot safely proceed.

### 4. Kernel Panic Mechanism
When a fatal failure occurs (or `ASSERT` fails), `kernel_panic()` is invoked.
`kernel_panic()` guarantees the following safe-halt semantics:
1. Interrupts are immediately disabled locally (`cli`).
2. A formatted panic message, including file and line context, is dumped to the serial output.
3. The CPU is permanently halted via a `cli; hlt` loop.

*Note on SMP*: In Phase 22, `kernel_panic()` halts the local CPU. Cross-CPU NMI shootdowns (to halt the remaining CPUs synchronously) are deferred to a later interrupt management phase.

## Consequences
- All new kernel functions that can fail should return `err_t` or embed error context.
- Hard invariants must use `ASSERT`.
- The system is now protected against compounding corruption by safely halting upon invariant violations.
