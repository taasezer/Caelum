# Phase 29 Understanding - Syscall Stability

## Objective
The objective of Phase 29 is to establish a rigorous, long-term stability model for the Caelum syscall ABI. Since the syscall dispatcher architecture was successfully completed in Phase 28, Phase 29 focuses on defining the versioning, compatibility, feature discovery, and deprecation mechanics. This ensures that as Caelum evolves, userspace binaries remain compatible or can gracefully fallback when interacting with newer or older kernel versions.

## Requirements from PHASES.md
Define:
- syscall versioning
- compatibility
- feature discovery
- extension mechanism
- deprecated syscalls
- ABI guarantees

## Dependencies on Phase 24–28
- Phase 28 introduced the syscall families and the central dispatcher mechanism (`syscall.c`), and basic validation (`validate_user_ptr`). Phase 29 builds on this by adding a discovery syscall and documenting the guarantees for these families.
- Phase 27 established the hardware boundary (Ring 3 to Ring 0 transitions). The ABI (registers used for syscall arguments) was established and must be formally codified here.

## Current Architecture Relevant to Phase 29
- Syscalls are identified by a 64-bit number in `RAX`, composed of a family and specific index (e.g., `SYSCALL_FAMILY_PROCESS | 0x01`).
- Arguments are passed in `RDI`, `RSI`, `RDX`, `R10`, `R8`, `R9`.
- Error codes return in `RAX`, utilizing the standard negative errno format (`-ENOSYS`, etc.).

## Architectural Constraints & ABI Guarantees
1. **ABI Stability:** The mapping of registers for syscall arguments (`RDI`, `RSI`, `RDX`, `R10`, `R8`, `R9`) is permanent. `RAX` is permanently reserved for the syscall number on entry and the return value on exit. `RCX` and `R11` are destroyed by the `syscall` instruction.
2. **Family Stability:** Existing family base identifiers (e.g., `0x100` for process) and existing syscall indices cannot be repurposed.
3. **Struct Extensibility:** Any userspace pointer to a struct passed to a syscall must include a `size` field as its first member to allow the kernel to handle both older (smaller) and newer (larger) structs safely.

## Implementation Boundaries
- **In-Scope:** Adding a `SYS_VERSION` or `SYS_FEATURE_CHECK` syscall to `SYSCALL_FAMILY_SYSINFO`. Documenting the ABI in `syscall.h`.
- **Out-of-Scope:** Implementing specific feature-rich syscalls (e.g., memory mapping, file system operations). Those belong to future phases.

## Feature Discovery and Extension Mechanism
To allow userspace to discover if a syscall family or feature is supported, we will add a `sys_system_info` or `sys_feature_check` syscall. If a syscall is deprecated, it will still exist to return `-ENOSYS` or a specific deprecated error code (`-EOPNOTSUPP`) rather than panic or crash.

## Failure Scenarios & Adversarial Cases
- **Adversarial:** A binary passes a `size` parameter for an extensible struct that is astronomically large, causing an integer overflow when allocating kernel buffer space, or reading outside user memory.
- **Adversarial:** A binary relies on undefined behavior (e.g., relying on the kernel preserving `R11` across a syscall, which the CPU destroys).
- **Failure:** An older kernel receives a struct size larger than it knows; it must ensure that the extra fields provided by userspace are zeroed, otherwise it must reject the call. (Typical Linux `copy_struct_from_user` semantics).

## Testing Strategy
- Introduce a new syscall `SYS_FEATURE_CHECK` in `SYSCALL_FAMILY_SYSINFO`.
- Write a temporary `syscall_audit.c` payload that queries the system version and supported features.
- Test that checking an unknown feature returns an appropriate status (e.g., 0 for unsupported).
- Verify that `RCX` and `R11` are correctly handled (or at least that we don't accidentally leak kernel state in them on return).

## Exit Criteria
- Syscall ABI and stability rules are strictly documented in `syscall.h`.
- A feature discovery syscall (`SYS_FEATURE_CHECK`) is implemented.
- Tests confirm feature discovery works and gracefully handles unknown features.
- Temporary tests are cleaned up.
- Code compiles, QEMU boots, and previous Phase 28 capabilities do not regress.
