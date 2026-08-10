# ADR 0001: Subsystem-Driven Monorepo Architecture

## 1. Context and Problem Statement

Caelum is designed as a highly scalable, multi-architecture, general-purpose operating system. A flat or purely monolithic repository structure typically couples kernel internals to userspace applications, making security boundaries difficult to enforce and porting nearly impossible without massive refactoring. 

Phase 6 authorizes the definition of the repository architecture. We must define a structure that supports the monorepo vision while strictly enforcing isolation between the kernel, the runtime, hardware drivers, and the SDK, **without prematurely selecting the internal kernel architecture** (e.g., monolithic vs microkernel) or the implementation language.

## 2. Alternatives Considered

1. **Polyrepo (Multiple Repositories):** Separate repositories for kernel, runtime, and tools.
   - *Trade-off:* Enforces hard boundaries but violates the explicitly mandated monorepo ecosystem and complicates cross-component CI/CD.
2. **Layer-Driven Monorepo:** Grouped strictly by execution privilege (e.g., `ring0/`, `ring3/`).
   - *Trade-off:* Forces an immediate decision on kernel architecture. For instance, putting drivers in `ring0/` forces a monolithic architecture, violating the Phase Scope Lock.
3. **Subsystem-Driven Monorepo (Selected):** Grouped by logical capability regardless of eventual privilege level (`kernel/`, `drivers/`, `fs/`, `runtime/`).

## 3. Decision

We will adopt a **Subsystem-Driven Monorepo** architecture. The repository topology will strictly enforce dependency direction via isolated subsystem directories.

### 3.1 Repository Topology

- `boot/`: Bootloader and firmware interfacing logic (e.g., UEFI).
- `kernel/`: Core resource manager (compute, memory, scheduling, IPC).
  - `kernel/arch/`: Architecture-specific kernel implementations (e.g., `x86_64/`).
  - `kernel/generic/`: Architecture-independent core logic.
  - `kernel/include/`: Internal kernel APIs (strictly private to `kernel/`).
- `runtime/`: Userspace compatibility layers isolating POSIX/legacy requirements from the kernel.
- `libc/`: The standard C library implementation.
- `userspace/`: Base system applications and utilities.
- `drivers/`: Hardware interaction code.
- `fs/`: Filesystem implementations.
- `net/`: Network protocol stacks.
- `vm/`: Virtualization and hypervisor abstractions.
- `containers/`: Sandboxing and namespace implementations.
- `sdk/`: Public headers, ABI definitions, and libraries for external developers.
- `tools/`: Host-side build tools, linters, and the `caelum` unified CLI.
- `build/`: Transient generated artifacts (strictly excluded from source control).
- `tests/`: Integration, system, and architecture tests.
- `benchmarks/`: Performance tracking.
- `docs/`: System documentation (including phases and guides).
- `specs/`: Formal specifications and protocols.
- `adr/`: Architectural Decision Records.
- `third_party/`: External dependencies explicitly vendored.

### 3.2 Dependency Boundaries and Rules

1. **Kernel Independence:** `kernel/` may not depend on `runtime/`, `libc/`, or `userspace/`. It sits at the bottom of the software stack.
2. **SDK as Contract:** `userspace/`, `runtime/`, and external components must interact with the kernel strictly through definitions in `sdk/` (the public ABI), never by directly including headers from `kernel/include/`.
3. **Subsystem Isolation:** `drivers/`, `fs/`, and `net/` are treated as standalone subsystems. The core `kernel/` must not depend on their internal implementation details.
4. **Host vs. Target:** `tools/` is executed on the host (the developer's machine) and must not include target-specific `kernel/` code.

## 4. Rationale

- Structuring around logical subsystems (`drivers/`, `fs/`) rather than privilege levels leaves the core Phase 6+ architectural choice (monolithic vs microkernel) deliberately unresolved. A filesystem in `fs/` could eventually be compiled into a monolithic kernel binary or executed as an isolated userspace server without altering the repository structure.
- Separating `sdk/` from `kernel/include/` mathematically prevents the kernel's internal data structures from bleeding into userspace, ensuring ABI stability and adhering to the Threat Model's isolation properties.
- Separating `kernel/arch/` from `kernel/generic/` fulfills the Portability requirements from Phase 2.

## 5. Consequences

- **Positive:** Adding a new CPU architecture only requires adding `kernel/arch/<arch>/` without touching `kernel/generic/`.
- **Positive:** Building the `caelum` CLI (`tools/`) requires zero cross-compilation target dependencies.
- **Negative:** The build system will eventually require sophisticated logic to link standalone subsystems (`drivers/`) into the correct execution context, depending on future architectural decisions.

## 6. What Remains Deliberately Unresolved

- **Implementation Language:** The directory structure is language-agnostic. No decision on C, Rust, C++, or Zig has been made.
- **Kernel Architecture:** The separation of `kernel/` and `fs/` does not mandate a microkernel; it merely enforces source-level modularity.
- **Build System:** The tool used to orchestrate the build (e.g., Make, CMake, Bazel, Cargo) is not selected.
- **Driver Model:** How drivers communicate with the kernel is undefined.
