# Caelum Project Foundation

## Project Philosophy
Caelum is a foundational operating system kernel built from first principles for modern computing. It is not a Linux clone, Unix reimplementation, or an experimental hobby project. It is designed to be the core of a larger computing ecosystem that prioritizes correctness, architectural clarity, long-term maintainability, and security over short-term implementation speed and legacy constraints. 

Caelum exists to answer the question: *If no operating system kernel existed today, how would we design one?* It respects mature engineering practices from existing systems while consciously rejecting historical baggage that no longer serves a modern architectural purpose.

## Scope and Goals
The goal of Caelum is to provide a single, coherent, extensible, and general-purpose kernel architecture. It is designed to scale across multiple environments without specializing its core structure. Features and capabilities emerge from a strong architectural foundation, rather than the architecture existing merely to support features. 

Caelum is the kernel layer of the platform; TaaOS is its intended first consumer operating system. Caelum remains strictly independent of TaaOS and must be theoretically capable of supporting other operating systems.

## What Problems Is Caelum Solving?
- **Architectural Debt:** Existing major kernels carry decades of assumptions and legacy abstractions (e.g., traditional Unix permissions, tightly-coupled monolithic designs). Caelum solves this by building modern abstractions (e.g., potential capability-based security, strict modularity) from scratch.
- **Environment Specialization:** Kernels are often specialized (e.g., embedded vs. server). Caelum aims to solve this through "Kernel Personalities" and a unified architecture that adapts to its workload.
- **Tight Coupling with Legacy Ecosystems:** Caelum strictly isolates compatibility requirements (like POSIX, Linux, or Windows binaries) into userspace Runtime environments, keeping the kernel clean and focused on pure resource management.

## What Environments Must It Support?
Caelum is designed to naturally scale across the computing continuum:
- Embedded Devices and Industrial Systems
- Desktop Operating Systems
- Servers, Clusters, and Cloud Platforms
- Virtual Machines and Container Hosts
- High-Performance and AI Workloads
- Robotics and Automotive Systems
- Future CPU Architectures

## What Does "General-Purpose" Mean?
In the context of Caelum, "general-purpose" means truly general. The kernel architecture does not assume or optimize exclusively for a single market (such as only desktops or only servers). Configuration and runtime personalities may differ per deployment, but the fundamental architectural primitives (memory management, scheduling, IPC, capability handling) remain identical.

## Minimum Supported System
At this foundational stage, the baseline reference system for theoretical and initial prototype implementation is:
- **Architecture:** x86_64
- **Firmware:** UEFI
- **Development/Testing:** QEMU
- **Interrupts:** APIC
- **Discovery:** ACPI
*(Note: Support for other architectures such as ARM64 and RISC-V are explicit long-term goals, but are deferred to specific future phases. See `PHASES.md` Phase 5 and Phase 167+)*.

## Explicit Non-Goals
To prevent scope creep and ensure the core architecture is well-founded, the following are explicitly **out of scope** for the early/current development eras:
- Competing directly with or attempting to defeat Linux.
- Immediate multi-architecture support (focusing on x86_64 first).
- Complete native POSIX/Linux/Windows compatibility within the kernel (this belongs in the userspace Runtime layer).
- Building custom compilers, linkers, bootloaders, or package formats prematurely (existing mature tools like LLVM, Clang, QEMU will be used until they are demonstrably insufficient).
- Providing a desktop environment (a userspace concern).
- Implementing a distributed kernel architecture without rigorous future research.
- Hard real-time guarantees without formal analysis and proof.
