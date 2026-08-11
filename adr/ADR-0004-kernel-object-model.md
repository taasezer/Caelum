# ADR 0004: Kernel Object Model & Implementation Language

## Status
Accepted (Phase 19)

## Context
Phase 19 requires determining what a "kernel resource" is, how it is managed, and making a formal architectural decision on the primary kernel implementation language. 

The evaluation criteria included ABI compatibility, integration with the existing x86_64 bootstrap, FFI complexity, memory management, SMP architecture, security, tooling, and future portability to AArch64 and RISC-V.

## Language Decision
We investigated three primary candidates: C, C++, and Rust.

### Alternatives Investigated
1. **Rust**: Offers exceptional memory safety via the borrow checker. However, implementing the kernel in Rust requires introducing `rustc`/`cargo` to the build pipeline and creating extensive FFI bindings to interact with the existing C/Assembly boot path (Phases 14-18). Managing self-referential kernel structures natively in safe Rust often requires complex abstractions (`Arc<Mutex<T>>` or heavy `unsafe` blocks), which runs counter to the project's goal of architectural clarity over language fanaticism.
2. **C++**: Offers RAII and standard smart pointers, aiding resource management. However, C++ introduces ABI complexity (name mangling), requires disabling exceptions and RTTI, and mandates custom implementations of global constructors/destructors and `operator new/delete`.
3. **C**: The current baseline of Phases 14-18. Offers a universally compatible ABI, trivial integration with the existing bootloader and hardware discovery code, and relies on the established LLVM toolchain without additional dependencies. 

### Decision
We will proceed with **C** as the primary kernel implementation language. 

This decision seamlessly preserves the verified Phase 14-18 boot path and maintains a standard C ABI boundary. To satisfy the `PHASES.md` Phase 20 requirement that "This must work across C and Rust", the kernel's object model will expose a stable, C-compatible ABI (opaque integer handles). This ensures that future components, whether written in C or Rust, can interact with kernel resources natively without tight coupling to a specific compiler toolchain.

## Kernel Object Model
To manage resources (processes, threads, events, IPC endpoints) safely in C without the strict memory safety guarantees of Rust or the RAII of C++, we require a rigorous abstraction.

### Decision
We adopt a **Handle-based Kernel Object Model**.

1. **`kobject`**: Every kernel resource inherits from a base `struct kobject`. This base structure is opaque to userspace and contains a reference count.
2. **Handles (`handle_t`)**: Instead of raw pointers, all interactions with kernel resources (from both userspace and higher-level kernelspace) occur via integer Handles.
3. **Handle Tables**: Resources are mapped to handles inside a Handle Table. This prevents use-after-free and arbitrary memory corruption by establishing a strict level of indirection. When a handle is closed, the underlying `kobject` refcount is decremented, and the object is destroyed only when the refcount reaches zero.

This handle-based approach mirrors robust architectures like Windows NT and Fuchsia/Zircon, providing a secure, uniform boundary that is easily consumable by any language FFI.

## Consequences
- **Positive:** No new toolchain dependencies. The Phase 14-18 boot path remains unbroken. The C ABI allows seamless future Rust integration at the userspace or kernel module boundary.
- **Negative:** Memory management and SMP synchronization of kernel objects remain the manual responsibility of the developer. Strict coding standards and future static analysis tools will be required to prevent reference-counting bugs or data races.
