# Caelum — Engineering Phases

> This document defines the complete engineering lifecycle of Caelum, from architectural research to a production-capable, self-hosting, multi-architecture operating system platform.
>
> A phase is not complete merely because code exists.
>
> A phase is complete only when its architecture, interfaces, implementation, testing, security implications, performance characteristics, documentation, and exit criteria have been sufficiently addressed.

---

# 0. How This Document Works

Caelum development is divided into phases.

Phases are ordered according to architectural dependency, not estimated development time.

A phase may contain:

- research
- architectural analysis
- experimentation
- prototyping
- implementation
- testing
- benchmarking
- security analysis
- documentation
- ADR creation

A later phase must not silently depend on an unresolved foundational decision.

## Phase States

Every phase has one of these states:

```text
PLANNED
RESEARCHING
DESIGNING
PROTOTYPING
IMPLEMENTING
VALIDATING
BLOCKED
ACCEPTED
SUPERSEDED
```

## A Phase Is Complete When

The following are satisfied:

```text
[ ] Problem is understood
[ ] Requirements are defined
[ ] Alternatives were investigated
[ ] Architecture was selected
[ ] Rejected alternatives are documented
[ ] Interfaces are defined
[ ] Security implications are understood
[ ] Failure modes are understood
[ ] Implementation is complete where required
[ ] Tests exist
[ ] Benchmarks exist where applicable
[ ] Documentation exists
[ ] ADRs are recorded
[ ] Exit criteria are satisfied
```

---

# PART I — PROJECT FOUNDATION

# PHASE 1 — Project Scope

Define exactly what Caelum is.

Questions:

- What problems is Caelum solving?
- What environments must it support?
- What does "general-purpose" mean?
- What is the minimum supported system?
- What is explicitly outside the scope?

Deliverables:

- `FOUNDATION.md`
- scope definition
- initial requirements

---

# PHASE 2 — System Requirements

Define functional requirements.

Categories:

- compute
- memory
- storage
- networking
- security
- virtualization
- embedded operation
- server operation
- desktop operation
- observability
- portability
- developer experience

Requirements must be testable wherever possible.

---

# PHASE 3 — Non-Goals

Create the explicit list of things Caelum will not attempt during each development era.

Examples:

- immediate multi-architecture support
- complete Windows compatibility
- complete Linux compatibility
- custom compiler
- custom linker
- custom bootloader
- custom package format
- desktop environment
- distributed kernel
- hard real-time guarantees without proof

Non-goals must be revisited periodically.

---

# PHASE 4 — Threat Model

Define the security model before implementing security-sensitive infrastructure.

Threats:

- malicious applications
- compromised drivers
- malicious users
- compromised peripherals
- DMA attacks
- memory corruption
- privilege escalation
- malicious packages
- supply-chain compromise
- compromised boot components

Deliverable:

`THREAT_MODEL.md`

---

# PHASE 5 — Hardware Capability Matrix

Define the minimum hardware capabilities Caelum expects.

Initial target:

```text
Architecture: x86_64
Firmware: UEFI
Development: QEMU
Interrupt architecture: APIC
Firmware discovery: ACPI
```

Document:

- required CPU features
- optional CPU features
- minimum memory
- supported firmware
- virtualization extensions
- IOMMU expectations
- timer capabilities

---

# PART II — DEVELOPMENT INFRASTRUCTURE

# PHASE 6 — Repository Architecture

Define the monorepo.

Initial conceptual structure:

```text
caelum/
├── boot/
├── kernel/
├── runtime/
├── libc/
├── userspace/
├── drivers/
├── fs/
├── net/
├── vm/
├── containers/
├── sdk/
├── tools/
├── build/
├── tests/
├── benchmarks/
├── docs/
├── specs/
├── adr/
└── third_party/
```

The structure must follow subsystem boundaries rather than arbitrary naming.

---

# PHASE 7 — Source Governance

Define:

- coding standards
- C standards
- Rust standards
- unsafe-code policy
- naming
- error handling
- logging
- comments
- documentation
- API conventions
- review rules

---

# PHASE 8 — Compiler and Toolchain

Establish the initial toolchain.

Investigate:

- LLVM
- Clang
- LLD
- GCC
- GNU binutils
- Rust toolchain
- cross compilation
- linker scripts
- debug information

Do not create custom tooling until existing tooling is insufficient.

---

# PHASE 9 — Reproducible Build Environment

Define:

- pinned toolchain versions
- dependency versions
- deterministic builds
- build metadata
- artifact hashes
- source provenance
- build isolation

---

# PHASE 10 — Developer CLI

Design the unified interface:

```bash
caelum build
caelum run
caelum test
caelum debug
caelum clean
caelum format
caelum lint
caelum benchmark
caelum package
caelum doctor
```

The CLI should abstract the underlying toolchain.

---

# PHASE 11 — CI/CD

Establish automated:

- compilation
- unit tests
- kernel boot tests
- QEMU tests
- static analysis
- formatting
- linting
- fuzzing
- benchmark regression checks
- artifact generation

---

# PHASE 12 — Documentation Infrastructure

Establish:

```text
FOUNDATION.md
ARCHITECTURE.md
PHASES.md
MASTER_CONTEXT.md
NON_GOALS.md
ROADMAP.md
```

and:

```text
adr/
ADR-XXXX-*.md
```

---

# PART III — BOOT AND MACHINE INITIALIZATION

# PHASE 13 — Boot Contract

Define the exact contract between firmware, boot code and kernel.

Determine:

- kernel image format
- entry point
- memory map
- command line
- framebuffer
- ACPI
- boot modules
- initramfs
- random seed
- firmware information

---

# PHASE 14 — UEFI Boot

Implement the first boot path.

Target:

```text
UEFI
 ↓
Caelum boot stage
 ↓
Kernel
```

Do not create a custom firmware ecosystem.

---

# PHASE 15 — Early CPU Initialization

Implement:

- x86_64 long mode assumptions
- GDT
- IDT
- control registers
- CPU feature discovery
- exception handling
- basic CPU-local state

---

# PHASE 16 — Early Memory Initialization

Before the general memory manager exists:

- consume firmware memory map
- reserve kernel image
- reserve boot structures
- establish early allocator
- establish initial page tables

---

# PHASE 17 — ACPI and Hardware Discovery

Implement:

- ACPI table discovery
- CPU discovery
- interrupt controller discovery
- timer discovery
- NUMA topology discovery where available
- PCI root discovery

---

# PHASE 18 — SMP Bootstrap

Bring additional CPUs online.

Define:

- CPU startup
- CPU-local storage
- per-CPU data
- CPU identification
- inter-processor interrupts
- CPU shutdown

---

# PART IV — CORE KERNEL MODEL

# PHASE 19 — Kernel Object Model

Determine what a kernel resource is.

Possible concepts:

- objects
- handles
- descriptors
- capabilities
- references
- namespaces

Resources include:

- process
- thread
- file
- directory
- socket
- device
- timer
- IPC endpoint
- shared memory
- VM
- container

---

# PHASE 20 — Resource Lifetime

Define:

- ownership
- reference counting
- destruction
- orphaning
- inheritance
- duplication
- transfer
- revocation

This must work across C and Rust.

---

# PHASE 21 — Handle / Capability Architecture

Determine:

- handle representation
- rights
- permission checking
- duplication
- inheritance
- transfer
- revocation
- namespace isolation

---

# PHASE 22 — Kernel Error Model

Define:

- kernel errors
- userspace errors
- error numbers
- error objects
- panic conditions
- recoverable failures
- fatal failures

---

# PHASE 23 — Kernel Synchronization Primitives

Design:

- atomics
- spinlocks
- mutexes
- reader/writer locks
- semaphores
- condition variables
- wait queues
- futex-like mechanisms
- lock-free structures where justified

---

# PART V — EXECUTION MODEL

# PHASE 24 — Process Model

Define:

- process
- address space
- resource ownership
- parent/child relationships
- process lifecycle
- exit semantics
- process groups if required

---

# PHASE 25 — Thread Model

Define:

- kernel threads
- userspace threads
- thread-local storage
- thread lifecycle
- thread identity
- thread ownership

---

# PHASE 26 — Context Switching

Implement and validate:

- register state
- stack switching
- address-space switching
- FPU/SIMD state
- CPU-local state
- context-switch accounting

---

# PHASE 27 — Userspace ABI
**State:** COMPLETED

Define:

- calling convention
- register usage
- syscall entry
- syscall return
- ABI versioning
- structure layout
- alignment
- compatibility strategy

---

# PHASE 28 — Syscall Architecture
**State:** COMPLETED

Design syscall families:

```text
process
thread
memory
filesystem
device
IPC
network
time
synchronization
security
system information
```

Avoid exposing internal kernel implementation details.

---

# PHASE 29 — Syscall Stability
**State:** COMPLETED

Define:

- syscall versioning
- compatibility
- feature discovery
- extension mechanism
- deprecated syscalls
- ABI guarantees

---

# PART VI — MEMORY

# PHASE 30 — Physical Memory Architecture
**State:** COMPLETED

Define:

- page size
- physical frames
- memory zones
- reserved memory
- firmware memory
- allocation policy
- fragmentation strategy

---

# PHASE 31 — Physical Page Allocator
**State:** COMPLETED

Implement and test:

- allocation
- freeing
- zeroing
- alignment
- fragmentation
- concurrent allocation

---

# PHASE 32 — Kernel Heap
**State**: COMPLETED
**Objective**: Implement dynamic memory allocation for kernel objects.
**Requirements**:
- slab/slub-like allocator
- object caches
- general heap
- per-CPU caches
- fragmentation
- allocation failure

---

# PHASE 33 — DMA Memory
**State**: COMPLETED

Define:

- DMA-safe allocation
- physical/virtual mappings
- cache coherency
- bounce buffers
- IOMMU interaction

---

# PHASE 34 — NUMA Architecture

Define:

- NUMA nodes
- node-local allocation
- CPU/node affinity
- remote memory
- migration
- NUMA-aware caches

The first implementation may be limited.

The architecture must not prevent expansion.

---

# PHASE 35 — Virtual Memory Architecture

Define:

- virtual address space
- user/kernel separation
- canonical addressing
- kernel mapping
- page table hierarchy
- mapping permissions

---

# PHASE 36 — Page Tables

Implement x86_64 page tables.

Investigate:

- 4-level paging
- 5-level paging
- huge pages
- shared mappings

Choose initial support explicitly.

---

# PHASE 37 — Virtual Memory Operations

Implement:

- map
- unmap
- protect
- remap
- shared mappings
- guard pages
- copy-on-write

---

# PHASE 38 — Page Fault Handling

Define:

- valid faults
- invalid faults
- lazy allocation
- demand paging
- executable mappings
- stack growth
- fault recovery

---

# PHASE 39 — TLB Architecture

Handle:

- invalidation
- local flushes
- SMP shootdowns
- batching
- performance measurement

---

# PHASE 40 — Memory Reclamation

Later-stage subsystem.

Define:

- page reclaim
- cache reclaim
- swapping
- memory pressure
- OOM behavior
- memory accounting

---

# PART VII — IPC AND SYNCHRONIZATION

# PHASE 41 — IPC Architecture
**State:** COMPLETED

Evaluate:

- message passing
- channels
- ports
- queues
- shared memory
- events

---

# PHASE 42 — Kernel IPC Implementation
**State:** COMPLETED

[x] **Phase 42**: Kernel IPC Implementation
  - *Goal*: Implement the actual IPC mechanism, handle endpoints, capability transfer, and syscalls.

Validate:

- latency
- throughput
- concurrency
- failure handling
- security

---

# PHASE 43 — Shared Memory

Define:

- creation
- mapping
- ownership
- permissions
- synchronization
- lifecycle

---

# PHASE 44 — Asynchronous I/O Model

Investigate:

- completion queues
- event loops
- async syscalls
- cancellation
- polling
- notification mechanisms

---

# PART VIII — SCHEDULER

# PHASE 45 — Scheduling Contract

Define exactly what the scheduler promises.

Questions:

- fairness?
- latency?
- priority?
- throughput?
- deadlines?
- real-time?

---

# PHASE 46 — Preemption

Implement:

- timer-driven preemption
- voluntary yield
- kernel preemption policy
- critical sections

---

# PHASE 47 — Scheduling Classes

Investigate:

- fair scheduling
- priority scheduling
- deadline scheduling
- real-time scheduling
- background scheduling

---

# PHASE 48 — SMP Scheduling

Implement:

- per-CPU run queues
- CPU affinity
- migration
- load balancing
- work stealing

---

# PHASE 49 — NUMA Scheduling

Integrate:

- CPU locality
- memory locality
- migration
- balancing

---

# PHASE 50 — Real-Time Model

Determine whether Caelum supports:

- soft real-time
- hard real-time
- deadline scheduling

No hard guarantees without formal analysis.

---

# PHASE 51 — Scheduler Benchmarking

Measure:

- context-switch latency
- wake-up latency
- scheduling latency
- throughput
- fairness
- scalability
- CPU utilization

---

# PART IX — INTERRUPTS AND TIMERS

# PHASE 52 — Interrupt Architecture

Define:

- exceptions
- IRQs
- interrupt routing
- interrupt affinity
- interrupt priorities

---

# PHASE 53 — APIC

Implement:

- local APIC
- I/O APIC
- IPIs
- interrupt routing

---

# PHASE 54 — MSI / MSI-X

Support modern PCI interrupt mechanisms.

---

# PHASE 55 — Timer Architecture

Evaluate:

- TSC
- HPET
- APIC timer
- clocksource
- clockevent

---

# PHASE 56 — Tickless Kernel

Determine whether and how Caelum uses tickless scheduling.

---

# PHASE 57 — High Resolution Timers

Implement:

- timer queues
- deadlines
- sleep
- wake-up
- cancellation

---

# PART X — DEVICE AND DRIVER ARCHITECTURE

# PHASE 58 — Device Model

Define:

- device
- bus
- driver
- controller
- resource
- device tree equivalent if required

---

# PHASE 59 — Driver Lifecycle

Define:

```text
discover
bind
initialize
operate
suspend
resume
unbind
remove
```

---

# PHASE 60 — Driver Isolation

Evaluate:

- kernel drivers
- userspace drivers
- hybrid model

Use security and performance measurements.

---

# PHASE 61 — PCI

Implement:

- enumeration
- configuration space
- BARs
- interrupts
- DMA
- hotplug

---

# PHASE 62 — IOMMU

Investigate:

- Intel VT-d
- AMD IOMMU
- device isolation
- DMA protection

---

# PHASE 63 — Storage Drivers

First targets may include:

- virtio-blk
- NVMe

QEMU-friendly devices should be prioritized.

---

# PHASE 64 — Network Drivers

Prioritize virtualized hardware first.

---

# PHASE 65 — Input Devices

Later support:

- keyboard
- mouse
- HID

---

# PHASE 66 — Display Architecture

Eventually define:

- framebuffer
- display devices
- GPU abstraction
- graphics memory
- command submission

---

# PART XI — STORAGE

# PHASE 67 — Block Layer

Define:

- block devices
- request queues
- I/O scheduling
- asynchronous I/O
- completion

---

# PHASE 68 — Page / Buffer Cache

Define:

- caching
- writeback
- coherency
- eviction
- dirty pages

---

# PHASE 69 — VFS

Define:

- vnode/inode equivalent
- file object
- directory
- mount
- namespace
- permissions

---

# PHASE 70 — Filesystem ABI

Define filesystem ↔ kernel contracts.

---

# PHASE 71 — Initial Filesystem

Select a practical first filesystem.

Do not invent one merely because Caelum is new.

---

# PHASE 72 — Filesystem Reliability

Implement:

- crash consistency
- journaling or equivalent
- recovery
- corruption detection

---

# PART XII — NETWORKING

# PHASE 73 — Network Object Model

Integrate sockets/network endpoints with the kernel object model.

---

# PHASE 74 — Network Buffer Architecture

Define:

- packet buffers
- zero-copy
- DMA
- scatter/gather
- memory ownership

---

# PHASE 75 — Network Stack

Implement progressively:

```text
Ethernet
ARP / Neighbor Discovery
IPv4
IPv6
UDP
TCP
```

---

# PHASE 76 — Async Networking

Integrate with the async I/O architecture.

---

# PHASE 77 — Network Namespaces

Required later for containers and isolation.

---

# PHASE 78 — Network Security

Implement:

- firewall architecture
- packet filtering
- socket permissions
- network isolation

---

# PART XIII — SECURITY

# PHASE 79 — Privilege Model

Define:

- kernel privilege
- userspace privilege
- administrative authority
- service authority

---

# PHASE 80 — Capability System

If selected, define:

- capability rights
- propagation
- delegation
- revocation

---

# PHASE 81 — Process Isolation

Validate:

- address-space isolation
- handle isolation
- namespace isolation
- privilege boundaries

---

# PHASE 82 — Secure Boot

Integrate:

- UEFI Secure Boot
- kernel verification
- signed modules
- trust chain

---

# PHASE 83 — Kernel Module Security

Define:

- module signing
- loading policy
- trust
- isolation

---

# PHASE 84 — Cryptographic Infrastructure

Use established cryptographic implementations.

Do not invent cryptography.

---

# PHASE 85 — Audit and Security Observability

Define:

- security logs
- audit events
- policy violations
- forensic information

---

# PHASE 86 — Kernel Fuzzing

Fuzz:

- syscalls
- parsers
- IPC
- filesystem
- networking
- device interfaces

---

# PART XIV — USERSPACE

# PHASE 87 — Init

Create the smallest viable init process.

---

# PHASE 88 — libc

Determine:

- ABI
- syscall wrappers
- memory
- threading
- filesystem
- networking

---

# PHASE 89 — C Runtime

Implement the minimum runtime necessary for native applications.

---

# PHASE 90 — Rust Userspace Runtime

Define:

- allocator
- panic behavior
- syscall bindings
- threading
- async support

---

# PHASE 91 — Shell

Create a minimal development shell.

---

# PHASE 92 — Core Utilities

Implement or port:

- process tools
- filesystem tools
- memory tools
- networking tools
- system information tools

---

# PHASE 93 — Service Manager

Eventually define the TaaOS service lifecycle.

---

# PART XV — RUNTIME AND PLATFORM

# PHASE 94 — Caelum Runtime

Define the role of the runtime.

It must not duplicate kernel responsibilities.

---

# PHASE 95 — Native Application Model

Define:

- executable format
- application metadata
- lifecycle
- permissions
- capabilities

---

# PHASE 96 — Async Runtime

Integrate kernel asynchronous facilities.

---

# PHASE 97 — Application Sandboxing

Define application-level security.

---

# PHASE 98 — Compatibility Architecture

Define how compatibility layers interact with Caelum.

---

# PART XVI — EXECUTABLES AND LINKING

# PHASE 99 — Executable Format

Initially evaluate:

- ELF
- PE/COFF
- custom formats

Prefer existing mature formats unless requirements justify otherwise.

---

# PHASE 100 — Dynamic Linking

Define:

- shared libraries
- loader
- symbol resolution
- relocations
- TLS

---

# PHASE 101 — Static Linking

Ensure reproducible native binaries can be produced.

---

# PHASE 102 — Debugging ABI

Define:

- symbols
- DWARF
- stack unwinding
- crash information

---

# PART XVII — PACKAGE SYSTEM

# PHASE 103 — Package Requirements

Define what a package must represent.

---

# PHASE 104 — Package Format Research

Evaluate:

- DEB
- RPM
- APK
- OCI
- Flatpak
- AppImage
- Nix
- other relevant formats

---

# PHASE 105 — Package Security

Define:

- signing
- provenance
- verification
- trusted sources

---

# PHASE 106 — Dependency System

Define:

- dependencies
- versions
- conflicts
- optional dependencies

---

# PHASE 107 — Atomic Updates

Implement:

- transactional updates
- rollback
- recovery

---

# PART XVIII — BUILD ECOSYSTEM

# PHASE 108 — Kernel Build

Automate:

- cross compilation
- kernel configuration
- linking
- images
- debug builds

---

# PHASE 109 — Userspace Build

Integrate userspace builds.

---

# PHASE 110 — SDK

Provide:

- headers
- libraries
- compiler configuration
- debugger support
- development tools

---

# PHASE 111 — Cross Compilation

Support building Caelum from external operating systems.

---

# PHASE 112 — Reproducible Release Builds

Verify:

```text
same source
+
same toolchain
=
same artifact
```

where technically achievable.

---

# PART XIX — OBSERVABILITY

# PHASE 113 — Kernel Logging

Define:

- log levels
- structured logs
- early boot logging
- persistent logging

---

# PHASE 114 — Kernel Tracing

Define:

- tracepoints
- events
- tracing buffers
- user/kernel tracing

---

# PHASE 115 — Profiling

Support:

- CPU profiling
- scheduler profiling
- memory profiling
- I/O profiling

---

# PHASE 116 — Crash Diagnostics

Implement:

- panic reports
- stack traces
- register dumps
- crash dumps
- symbolization

---

# PHASE 117 — Performance Telemetry

Define stable metrics for:

- scheduler
- memory
- I/O
- networking
- IPC

---

# PART XX — TESTING

# PHASE 118 — Unit Testing

Test isolated components.

---

# PHASE 119 — Kernel Integration Testing

Test subsystem interactions.

---

# PHASE 120 — Boot Testing

Automatically verify:

- boot
- initialization
- userspace transition

---

# PHASE 121 — QEMU Test Harness

Create automated machine-level testing.

---

# PHASE 122 — Hardware Testing

Introduce real x86_64 hardware.

---

# PHASE 123 — Stress Testing

Test:

- SMP
- memory pressure
- process creation
- IPC
- I/O
- networking

---

# PHASE 124 — Concurrency Testing

Focus on:

- races
- deadlocks
- lock ordering
- starvation
- atomicity

---

# PHASE 125 — Fault Injection

Simulate:

- allocation failure
- device failure
- corrupted input
- process crashes
- I/O errors

---

# PHASE 126 — Fuzzing Infrastructure

Create reusable fuzzing infrastructure.

---

# PHASE 127 — Formal Verification Research

Identify components where formal verification provides disproportionate value.

Potential targets:

- IPC
- memory isolation
- capability system
- scheduler invariants
- synchronization primitives

Do not attempt to formally verify the entire kernel by default.

---

# PART XXI — PERFORMANCE

# PHASE 128 — Benchmark Framework

Create standardized benchmarks.

---

# PHASE 129 — Kernel Microbenchmarks

Measure:

- syscall latency
- context switching
- IPC
- allocation
- page faults
- synchronization

---

# PHASE 130 — Scheduler Benchmarks

Measure:

- latency
- fairness
- throughput
- scalability

---

# PHASE 131 — Memory Benchmarks

Measure:

- allocation
- mapping
- TLB behavior
- page faults
- NUMA behavior

---

# PHASE 132 — I/O Benchmarks

Measure:

- storage latency
- throughput
- queue depth
- cache effects

---

# PHASE 133 — Network Benchmarks

Measure:

- packet throughput
- latency
- socket performance
- zero-copy effectiveness

---

# PHASE 134 — Regression Detection

Every optimization must be evaluated against historical benchmarks.

---

# PART XXII — VIRTUALIZATION

# PHASE 135 — Virtual Machine Abstraction

Define VM objects.

---

# PHASE 136 — Virtual CPU

Define:

- vCPU
- register state
- scheduling
- interrupts

---

# PHASE 137 — Memory Virtualization

Investigate:

- EPT
- NPT
- nested paging

---

# PHASE 138 — Device Virtualization

Investigate:

- virtio
- passthrough
- IOMMU
- virtual devices

---

# PHASE 139 — Hypervisor Integration

Determine whether virtualization is:

- kernel-integrated
- separate service
- separate subsystem

---

# PART XXIII — CONTAINERS

# PHASE 140 — Namespace Architecture

Potential namespaces:

- process
- network
- filesystem
- user
- device

---

# PHASE 141 — Resource Isolation

Define:

- CPU limits
- memory limits
- I/O limits
- process limits

---

# PHASE 142 — Container Runtime

Build only after isolation primitives are mature.

---

# PHASE 143 — Container Networking

Integrate network namespaces.

---

# PHASE 144 — Container Storage

Integrate filesystem/storage isolation.

---

# PART XXIV — COMPATIBILITY

# PHASE 145 — POSIX Compatibility

Determine which POSIX interfaces Caelum provides.

Do not promise full POSIX compliance accidentally.

---

# PHASE 146 — Linux Compatibility Research

Identify:

- syscall dependencies
- ABI expectations
- userspace assumptions

---

# PHASE 147 — Linux Compatibility Layer

Only begin after native APIs are stable enough.

---

# PHASE 148 — Windows Compatibility Research

Investigate:

- Win32
- NT semantics
- PE
- system calls
- compatibility layers

This is a long-term project.

---

# PHASE 149 — Binary Translation

Investigate where binary translation provides value.

---

# PHASE 150 — WebAssembly

Evaluate WebAssembly as a portable application target.

---

# PART XXV — TaaOS MIGRATION

# PHASE 151 — TaaOS Dependency Audit

Identify everything currently dependent on Linux.

Categories:

- syscalls
- kernel APIs
- drivers
- filesystem
- networking
- process management
- build system
- userspace

---

# PHASE 152 — TaaOS Abstraction Layer

Separate TaaOS platform logic from Linux-specific assumptions.

---

# PHASE 153 — TaaOS Minimal Userspace

Port the minimum userspace required for Caelum.

---

# PHASE 154 — TaaOS Runtime Port

Port the runtime/platform services.

---

# PHASE 155 — TaaOS Storage Port

Move TaaOS storage infrastructure to Caelum.

---

# PHASE 156 — TaaOS Networking Port

Move network services.

---

# PHASE 157 — TaaOS Driver Port

Replace Linux-dependent driver assumptions.

---

# PHASE 158 — Linux Removal

Systematically eliminate Linux dependencies.

---

# PHASE 159 — Native TaaOS on Caelum

Milestone:

```text
TaaOS
  ↓
Caelum
  ↓
Hardware
```

without Linux underneath.

---

# PART XXVI — SELF-HOSTING

# PHASE 160 — Native Development Environment

Run development tools on TaaOS/Caelum.

---

# PHASE 161 — Native Compiler Toolchain

Port required compilers/toolchains.

---

# PHASE 162 — Native Build System

Build Caelum from Caelum itself.

---

# PHASE 163 — Native Package Creation

Create packages natively.

---

# PHASE 164 — Self-Hosting Milestone

Milestone:

```text
Caelum/TaaOS
    ↓
Compiler
    ↓
Build System
    ↓
Caelum
```

---

# PART XXVII — MULTI-ARCHITECTURE

# PHASE 165 — Hardware Abstraction Audit

Identify architecture-specific assumptions.

---

# PHASE 166 — Architecture HAL

Formalize:

- CPU abstraction
- MMU
- interrupts
- timers
- atomic operations
- context switching

---

# PHASE 167 — ARM64 Port

Port Caelum to ARM64.

---

# PHASE 168 — ARM64 Validation

Test:

- real hardware
- virtualization
- SMP
- memory
- drivers

---

# PHASE 169 — RISC-V Port

Port Caelum to RISC-V.

---

# PHASE 170 — RISC-V Validation

Validate the architecture abstraction.

---

# PHASE 171 — Cross-Architecture ABI

Define portable userspace ABI requirements.

---

# PART XXVIII — EMBEDDED SYSTEMS

# PHASE 172 — Embedded Constraints

Evaluate:

- low RAM
- low storage
- no MMU
- limited peripherals
- power constraints
- deterministic behavior

---

# PHASE 173 — Embedded Profile

Determine whether Caelum supports a reduced profile.

---

# PHASE 174 — Real-Time Embedded Profile

Only if justified by architecture and guarantees.

---

# PHASE 175 — Microcontroller Research

Determine whether Caelum should support MMU-less systems.

This must not compromise the general-purpose architecture.

---

# PART XXIX — SERVER AND CLOUD

# PHASE 176 — Server Profile

Optimize and validate:

- high CPU counts
- large memory
- NUMA
- high I/O
- networking
- virtualization

---

# PHASE 177 — Cloud Profile

Investigate:

- cloud-init equivalent
- virtual hardware
- remote storage
- network virtualization
- observability

---

# PHASE 178 — High Availability

Define:

- service restart
- watchdogs
- failover
- crash recovery

---

# PHASE 179 — Live Update Research

Investigate:

- kernel updates
- service updates
- rollback
- live patching

Do not implement prematurely.

---

# PART XXX — DESKTOP

# PHASE 180 — Desktop Hardware Support

Expand:

- USB
- HID
- audio
- display
- storage
- networking

---

# PHASE 181 — Graphics Architecture

Define:

- GPU abstraction
- graphics memory
- command queues
- display management

---

# PHASE 182 — Windowing

Define userspace graphics infrastructure.

---

# PHASE 183 — Desktop Runtime

Integrate application lifecycle, permissions and graphics.

---

# PHASE 184 — Desktop Environment

Only after the underlying platform is stable.

---

# PART XXXI — RELIABILITY

# PHASE 185 — Crash Recovery

Define service and subsystem recovery.

---

# PHASE 186 — Watchdog Infrastructure

Implement system health monitoring.

---

# PHASE 187 — Persistent Diagnostics

Create persistent crash and diagnostic storage.

---

# PHASE 188 — Data Integrity

Validate:

- filesystem integrity
- memory integrity
- package integrity
- update integrity

---

# PHASE 189 — Disaster Recovery

Define recovery environments and procedures.

---

# PART XXXII — SECURITY HARDENING

# PHASE 190 — Kernel Attack Surface Review

Audit:

- syscalls
- drivers
- IPC
- filesystem
- networking
- modules

---

# PHASE 191 — Memory Safety Audit

Identify unsafe C/Rust boundaries.

---

# PHASE 192 — Privilege Boundary Audit

Review every privilege transition.

---

# PHASE 193 — Supply Chain Security

Secure:

- source
- dependencies
- compiler
- build system
- artifacts
- packages

---

# PHASE 194 — Reproducible Security Builds

Verify release artifacts independently.

---

# PHASE 195 — External Security Review

Eventually involve external reviewers.

---

# PART XXXIII — PRODUCTION READINESS

# PHASE 196 — API Stability

Freeze mature:

- syscall ABI
- userspace interfaces
- driver interfaces
- runtime APIs

---

# PHASE 197 — Configuration Stability

Define stable configuration mechanisms.

---

# PHASE 198 — Upgrade System

Implement safe upgrades.

---

# PHASE 199 — Recovery System

Ensure failed updates can be reversed.

---

# PHASE 200 — Release Engineering

Define:

- versions
- release channels
- artifacts
- signatures
- changelogs
- support policies

---

# PHASE 201 — Long-Term Support Strategy

Define whether Caelum releases have:

- rolling releases
- stable releases
- LTS releases
- security-only releases

---

# PART XXXIV — ECOSYSTEM

# PHASE 202 — SDK Distribution

Provide developers with:

- compiler configuration
- headers
- libraries
- debugger
- documentation

---

# PHASE 203 — Developer Documentation

Create:

- kernel development guide
- application development guide
- driver guide
- runtime guide
- architecture reference

---

# PHASE 204 — Package Repository

Establish package infrastructure.

---

# PHASE 205 — Application Distribution

Define application publishing.

---

# PHASE 206 — Driver Distribution

Define secure driver distribution.

---

# PHASE 207 — Community Infrastructure

Define:

- contribution workflow
- issue management
- RFC process
- design discussions
- security reporting

---

# PART XXXV — RESEARCH TRACK

These phases are intentionally independent of the core implementation timeline.

# PHASE 208 — Alternative Kernel Architectures

Continuously research:

- microkernels
- exokernels
- unikernels
- multikernels
- hybrid architectures

---

# PHASE 209 — Advanced Scheduling Research

Investigate:

- heterogeneous CPU scheduling
- deadline scheduling
- energy-aware scheduling
- machine-learning-assisted scheduling

---

# PHASE 210 — Advanced Memory Research

Investigate:

- persistent memory
- CXL
- heterogeneous memory
- memory tiering
- compressed memory

---

# PHASE 211 — Hardware Acceleration

Investigate:

- GPU
- NPU
- FPGA
- accelerator devices

---

# PHASE 212 — Distributed Computing

Investigate whether selected kernel abstractions could support distributed systems.

Do not turn Caelum into a distributed kernel without explicit architectural justification.

---

# PHASE 213 — AI-Native System Research

Investigate:

- AI-assisted scheduling
- AI-assisted debugging
- intelligent observability
- workload prediction
- autonomous performance analysis

AI must remain an optional optimization layer rather than a trusted kernel dependency.

---

# PHASE 214 — Formal Systems Research

Investigate formal methods for selected critical components.

---

# PART XXXVI — VALIDATION

# PHASE 215 — Architecture Review

Review the entire architecture.

Questions:

- Are subsystem boundaries coherent?
- Are abstractions justified?
- Are there circular dependencies?
- Are APIs stable?
- Are security boundaries clear?

---

# PHASE 216 — Dependency Graph Review

Produce a complete dependency graph of the kernel.

---

# PHASE 217 — Performance Review

Compare measured behavior against requirements.

---

# PHASE 218 — Security Review

Review the entire trusted computing base.

---

# PHASE 219 — Portability Review

Verify that architecture-specific assumptions are isolated.

---

# PHASE 220 — Maintainability Review

Evaluate:

- code complexity
- documentation
- subsystem ownership
- testing
- onboarding

---

# PART XXXVII — RELEASE CANDIDATE

# PHASE 221 — Release Candidate 0

Requirements:

- boot
- userspace
- core syscalls
- memory
- scheduler
- storage
- basic networking
- security baseline
- testing infrastructure

---

# PHASE 222 — Release Candidate Hardware

Validate against real hardware.

---

# PHASE 223 — Release Candidate Stress

Long-duration stress testing.

---

# PHASE 224 — Release Candidate Security

Security audit.

---

# PHASE 225 — Release Candidate Performance

Benchmark against defined requirements.

---

# PHASE 226 — Release Candidate Documentation

Ensure the system can actually be used by someone other than the original developer.

---

# PART XXXVIII — FIRST STABLE PLATFORM

# PHASE 227 — Caelum 1.0 Architecture Freeze

Freeze:

- kernel ABI
- major object model
- syscall architecture
- memory model
- scheduler contract
- driver model

---

# PHASE 228 — TaaOS 1.0 on Caelum

The first stable TaaOS release running natively on Caelum.

---

# PHASE 229 — Developer Platform

Third-party developers should be able to build native software.

---

# PHASE 230 — Production Validation

Validate server, desktop, embedded and virtualized environments according to their respective profiles.

---

# PHASE 231 — Caelum 1.0

Release.

---

# PART XXXIX — POST-1.0 DEVELOPMENT

# PHASE 232 — ABI Evolution

Evolve APIs without breaking existing applications.

---

# PHASE 233 — Kernel Live Evolution

Research safe kernel evolution.

---

# PHASE 234 — Advanced Virtualization

Expand VM capabilities.

---

# PHASE 235 — Advanced Containers

Expand container infrastructure.

---

# PHASE 236 — Advanced Hardware

Support additional devices and accelerators.

---

# PHASE 237 — Additional Architectures

Expand beyond x86_64, ARM64 and RISC-V as justified.

---

# PHASE 238 — Long-Term Architecture Reassessment

Periodically question fundamental assumptions.

Questions:

- Is the kernel architecture still appropriate?
- Are subsystem boundaries still correct?
- Are userspace boundaries correct?
- Are APIs still appropriate?
- Are new hardware models changing assumptions?

No architecture is sacred.

---

# PART XL — CONTINUOUS ENGINEERING

These are not one-time phases.

They continue throughout the project.

# CONTINUOUS — Documentation

Every architectural change must be documented.

---

# CONTINUOUS — Testing

Every subsystem must accumulate regression tests.

---

# CONTINUOUS — Benchmarking

Performance changes must be measurable.

---

# CONTINUOUS — Security

Security assumptions must be continuously reviewed.

---

# CONTINUOUS — Fuzzing

Security-sensitive interfaces should remain fuzzed.

---

# CONTINUOUS — Dependency Auditing

Third-party dependencies must be monitored.

---

# CONTINUOUS — Toolchain Auditing

Compilers and build tools are part of the trusted build environment.

---

# CONTINUOUS — Architecture Review

Major changes require architectural review.

---

# CONTINUOUS — AI-Assisted Engineering

AI may be used to:

- research
- analyze
- prototype
- review
- test
- document
- benchmark
- debug
- generate repetitive code

AI must not silently make architectural decisions.

All foundational decisions must remain explicit.

---

# PHASE COMPLETION TEMPLATE

Every phase should ultimately have a section following this structure:

```md
# Phase X — Name

## Objective

## Requirements

## Dependencies

## Research Questions

## Alternatives

## Decision

## Architecture

## Interfaces

## Security Considerations

## Performance Considerations

## Failure Modes

## Testing Strategy

## Benchmarks

## Implementation

## Documentation

## ADRs

## Exit Criteria

- [ ] ...
- [ ] ...
- [ ] ...

## Open Questions

## Status
```

---

# FINAL ENGINEERING RULE

The number of phases is not important.

The order and completeness are.

A phase must never be considered complete merely because the code compiles.

The actual lifecycle is:

```text
Question
   ↓
Research
   ↓
Requirements
   ↓
Alternatives
   ↓
Architecture
   ↓
Decision
   ↓
ADR
   ↓
Prototype
   ↓
Implementation
   ↓
Testing
   ↓
Benchmarking
   ↓
Security Review
   ↓
Documentation
   ↓
Exit Criteria
   ↓
Accepted
```

Caelum should be developed according to this lifecycle.

The objective is not to reach the final phase as quickly as possible.

The objective is to ensure that every foundational layer is understood before the layers above it depend upon it.

**Do not skip architectural questions because implementation is exciting.**

**Do not implement assumptions that have not been consciously chosen.**

**Do not call a subsystem complete until it can be explained, tested, measured and defended.**

**Architecture first. Evidence second. Implementation third.**

---

# THE ULTIMATE DEVELOPMENT LOOP

```text
┌──────────────────────────────┐
│       Identify Problem       │
└──────────────┬───────────────┘
               ↓
┌──────────────────────────────┐
│           Research           │
└──────────────┬───────────────┘
               ↓
┌──────────────────────────────┐
│      Generate Alternatives   │
└──────────────┬───────────────┘
               ↓
┌──────────────────────────────┐
│      Challenge Alternatives  │
└──────────────┬───────────────┘
               ↓
┌──────────────────────────────┐
│       Make Decision          │
└──────────────┬───────────────┘
               ↓
┌──────────────────────────────┐
│          Write ADR           │
└──────────────┬───────────────┘
               ↓
┌──────────────────────────────┐
│          Prototype           │
└──────────────┬───────────────┘
               ↓
┌──────────────────────────────┐
│        Implement             │
└──────────────┬───────────────┘
               ↓
┌──────────────────────────────┐
│          Test                │
└──────────────┬───────────────┘
               ↓
┌──────────────────────────────┐
│       Benchmark              │
└──────────────┬───────────────┘
               ↓
┌──────────────────────────────┐
│       Security Review        │
└──────────────┬───────────────┘
               ↓
┌──────────────────────────────┐
│        Document              │
└──────────────┬───────────────┘
               ↓
┌──────────────────────────────┐
│       Exit Criteria          │
└──────────────┬───────────────┘
               ↓
         NEXT PHASE
```

This is the engineering process Caelum follows.