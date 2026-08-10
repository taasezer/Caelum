# Non-Goals

This document defines what the Caelum platform will explicitly **NOT** attempt to provide, implement, guarantee, or optimize within various eras of its lifecycle. These non-goals act as deliberate scope boundaries to prevent feature creep, protect architectural purity, and preserve strict boundaries for future development.

---

## 1. Core Platform Non-Goals

### Legacy API Compatibility Inside the Kernel
- **Classification:** Permanent Non-Goal & Explicitly Rejected Direction
- **Definition:** The Caelum kernel will not natively expose, emulate, or implement legacy operating system APIs (such as POSIX, Linux syscalls, or Windows APIs).
- **Why it is outside scope:** Natively embedding translation layers bloats the core system and ties the kernel's evolution to the historical quirks of other operating systems.
- **Protected Principle:** Architectural clarity and strict separation of concerns (`FOUNDATION.md`).
- **Preserved Boundary:** Preserves the kernel-to-runtime abstraction boundary, ensuring the kernel ABI remains pure and purpose-built.

### Hard Real-Time Guarantees Without Formal Proof
- **Classification:** Early-Era Non-Goal
- **Definition:** The system will not guarantee strict microsecond-level hard real-time latency limits during initial development eras.
- **Why it is outside scope:** Establishing verifiable hard real-time behavior requires specialized scheduling proofs and extensive hardware analysis that distracts from building the foundational system architecture.
- **Protected Principle:** General-purpose applicability over premature specialization.
- **Preserved Boundary:** Prevents the scheduling architecture from becoming permanently coupled to narrow real-time edge cases before general throughput characteristics are stabilized.

### Distributed Kernel
- **Classification:** Deferred Capability / Research Topic
- **Definition:** Caelum will not function as a transparently distributed kernel (e.g., executing a single process seamlessly across multiple independent physical machines over a network).
- **Why it is outside scope:** Distributed state synchronization at the kernel level introduces immense complexity and failure modes that are unmanageable during initial foundation building.
- **Protected Principle:** System reliability and single-node correctness.
- **Preserved Boundary:** Preserves local node resource isolation boundaries until explicit network-transparent primitives are formally researched.

---

## 2. Hardware and Architecture Non-Goals

### Premature Hardware Breadth
- **Classification:** Early-Era Non-Goal
- **Definition:** Caelum will not immediately support multiple CPU architectures (e.g., ARM64, RISC-V, MIPS) or legacy 32-bit x86 architectures.
- **Why it is outside scope:** Supporting multiple CPU architectures simultaneously during initial bring-up multiplies the debugging surface and slows down core API stabilization.
- **Protected Principle:** Focus on architectural correctness over breadth.
- **Preserved Boundary:** Preserves the strict hardware-abstraction boundary by allowing the interface to mature against a single reference target (x86_64) before being generalized.

### Legacy Hardware Support
- **Classification:** Permanent Non-Goal
- **Definition:** Caelum will not support obsolete hardware discovery mechanisms or interfaces (e.g., BIOS, APM, ISA buses) where modern alternatives (e.g., UEFI, ACPI, PCIe) exist.
- **Why it is outside scope:** Maintaining legacy hardware drivers consumes massive engineering resources and forces architectural workarounds into modern memory and power management subsystems.
- **Protected Principle:** Modernity and long-term maintainability.
- **Preserved Boundary:** Preserves a clean firmware and driver API surface devoid of historical fallback logic.

---

## 3. Tooling and Compatibility Non-Goals

### Custom Toolchains
- **Classification:** Early-Era Non-Goal
- **Definition:** The project will not build a custom C compiler, linker, assembler, or bootloader. 
- **Why it is outside scope:** Mature, verifiable tools (LLVM, Clang, QEMU, GNU binutils) already exist. Building custom tools is a massive distraction from kernel development.
- **Protected Principle:** Utilizing existing robust tools before custom tools (`MASTER_CONTEXT.md`).
- **Preserved Boundary:** Prevents the ecosystem from becoming tightly coupled to esoteric, undocumented build processes.

### Native GUI / Desktop Environment
- **Classification:** Deferred Capability & Unsupported Environment (Early Eras)
- **Definition:** The project will not provide a graphical windowing system or desktop environment as part of the core initial platform deliverables.
- **Why it is outside scope:** Graphics drivers and compositors are notoriously complex and volatile. They require stable low-level IPC, memory sharing, and device management which must be rigorously tested first.
- **Protected Principle:** "Architecture Before Code" and bottom-up engineering.
- **Preserved Boundary:** Protects the low-level rendering and input abstraction boundaries from being rushed or bypassed to accommodate a graphical demo.

### Complete Feature Parity for Network Stacks
- **Classification:** Deferred Capability
- **Definition:** The platform will not immediately provide a complete, production-ready network protocol stack (e.g., full TCP/IP, IPv6, IPsec).
- **Why it is outside scope:** Implementing compliant and secure protocol stacks requires significant engineering effort that is secondary to establishing local compute, memory, and scheduling correctness.
- **Protected Principle:** Phased development and prioritization of core primitives.
- **Preserved Boundary:** Protects the foundational data transmission interfaces from being prematurely specialized to accommodate network protocol quirks.

### Legacy Filesystem Implementations
- **Classification:** Early-Era Non-Goal
- **Definition:** The project will not immediately provide parsing implementations for legacy file systems such as ext4, FAT32, or NTFS.
- **Why it is outside scope:** The initial phases focus on abstract persistent storage interfaces, not on ensuring bit-for-bit compatibility with existing on-disk formats.
- **Protected Principle:** Core abstraction design over feature completeness.
- **Preserved Boundary:** Prevents the generic storage API from being tightly coupled to the specific design of legacy disk layouts.
