# Hardware Capability Matrix

This document establishes the hardware primitives, capabilities, and differences across potential target architectures (x86_64, AArch64, RISC-V) relevant to the Caelum platform. It explicitly avoids selecting software abstractions to manage these differences.

## 1. Hardware Capability Matrix

| Capability | x86_64 | AArch64 | RISC-V (RV64) | Classification | Notes |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Privilege Levels** | Rings (0-3) | Exception Levels (EL0-EL3) | Privilege Modes (U, S, M) | Common Primitive | Standard isolated modes exist across all modern targets. |
| **Interrupt Controller** | APIC / x2APIC | GIC (v2/v3/v4) | PLIC / APLIC / AIA | Arch-Specific Primitive | Massive divergence in routing, prioritization, and configuration. |
| **MMU / Paging** | 4-level/5-level (4KB, 2MB, 1GB) | VMSA (4KB, 16KB, 64KB) | Sv39, Sv48, Sv57 (4KB, 2MB, 1GB) | Common Primitive | Translation mechanisms are similar, though control registers and features differ. |
| **IOMMU / DMA Protection**| VT-d / AMD-Vi | SMMU | IOMMU (extension) | Optional Capability | Essential for securely isolating physical drivers. |
| **Virtualization Ext.** | VT-x / AMD-V | EL2 (Virtualization Extension) | H-extension | Optional Capability | Required for nested or hardware-isolated virtualization. |
| **Timer Facilities** | TSC, HPET, APIC Timer | Generic Timer (CNTPCT) | mtime / stime | Common Primitive | Mechanisms for reading time differ greatly. |
| **Atomic Operations** | CMPXCHG (x86 memory model) | LL/SC, LSE (ARMv8.1) | LR/SC, AMO (A-extension) | Arch-Specific Primitive | Strong vs. weak memory ordering changes software requirements. |
| **Cache Coherence** | Hardware Coherent (TSO) | Weakly Ordered | Weakly Ordered | Arch-Specific Primitive | x86_64 guarantees coherence; AArch64/RISC-V require explicit barriers. |
| **Device Discovery** | ACPI, PCI Enumeration | Device Tree, ACPI (Servers) | Device Tree, ACPI (Servers) | Arch-Specific Primitive | Embedded typically lacks ACPI. |
| **Security Enclaves** | SGX, SEV | TrustZone | PMP, ePMP, TE | Optional Capability | Highly vendor-specific implementation details. |
| **Boot Firmware** | UEFI, legacy BIOS | UEFI, U-Boot | UEFI, U-Boot, OpenSBI | Arch-Specific Primitive | x86_64 heavily standardizes on UEFI; others fragment based on target. |

## 2. Capability Portability Classification

### Common Primitives
- **Privilege Separation:** User mode vs. Supervisor mode is universally supported across 64-bit general-purpose profiles.
- **Virtual Memory:** Paged MMUs with read/write/execute permissions are universal on non-embedded targets.
- **Timers:** High-resolution timers exist across all platforms, though mapped differently in memory or accessed via different system registers.

### Architecture-Specific Primitives
- **Exception and Interrupt Routing:** APIC vs. GIC vs. PLIC requires fundamentally different initialization and routing logic.
- **Memory Ordering:** x86_64 is strongly ordered (Total Store Order). AArch64 and RISC-V are weakly ordered.
- **Context Switching State:** Register file sizes, vector extensions (AVX vs. NEON vs. RVV), and saved state frames differ drastically.

### Optional / Required Capabilities
- **Required:** MMU (for general-purpose isolation), basic timers, minimum of 2 privilege levels (Supervisor/User).
- **Optional:** IOMMU, Hardware Virtualization extensions, Security Enclaves.

## 3. Boot Environment Analysis

- **UEFI:** Highly standardized, provides a rich pre-boot environment, graphics framebuffer, and memory map. Standard on x86_64 and emerging on AArch64/RISC-V servers.
- **U-Boot / Device Tree:** Standard for embedded AArch64/RISC-V. Passes a flattened device tree in memory rather than utilizing dynamic ACPI tables.
- **Legacy BIOS:** Deprecated. Assumed obsolete.
- **Firmware Trust (Assumption):** Secure boot mechanisms exist but require complex key infrastructure outside the scope of the core kernel code.

## 4. Virtualization and Security Hardware

- **Virtualization:** All three major architectures support hardware-assisted virtualization (VT-x, EL2, H-ext). Emulating these instructions in software without hardware support is categorized as a *Difficult-to-Emulate Capability*.
- **IOMMU:** Critical for isolating PCIe or DMA-capable devices. Without an IOMMU, driver isolation (as mandated by `THREAT_MODEL.md`) cannot be mathematically guaranteed against malicious DMA.

## 5. Embedded Constraints Analysis

Embedded RISC-V or AArch32/64 deployments frequently deviate from server norms:
- **No MMU:** Some RISC-V microcontrollers lack an MMU, offering only Physical Memory Protection (PMP). Caelum's Threat Model and Memory Requirements (Phases 2 & 4) implicitly rely on an MMU for robust isolation of arbitrary code. Targeting No-MMU systems would require a fundamentally different isolation architecture (e.g., software fault isolation), pushing it into the "Unsupported" category for general-purpose workloads.
- **Power and Memory:** Often heavily limited. Boot environments rely on fixed memory maps via Device Tree rather than dynamic discovery (ACPI/PCIe).

## 6. Initial Target Analysis: x86_64 + UEFI + QEMU

x86_64 + UEFI + QEMU is evaluated as the initial bootstrap environment.

- **What it provides:** A highly standardized boot protocol (UEFI), robust virtualization extensions (VT-x/VT-d), predictable device discovery (ACPI/PCIe), and mature tooling.
- **What it lacks:** It shields the developer from the complexities of weakly-ordered memory (due to x86 TSO) and fragmented boot protocols (Device Tree).
- **Why it is useful for bootstrap:** QEMU provides unparalleled debugging (GDB stub, predictable execution). UEFI standardizes the handoff, avoiding legacy real-mode assembly.
- **Dangerous Assumptions:** Baking in x86_64's strong memory ordering, assuming ACPI is the only way to discover hardware, or assuming APIC structures define the universal interrupt model would cripple portability to AArch64/RISC-V.

**Classification:** **PROPOSED INITIAL TARGET** (Not a permanent architectural decision).

## 7. Cross-Architecture Abstractions Needed (OPEN ARCHITECTURAL QUESTIONS FOR PHASE 6+)

To support multiple architectures, future phases must design abstractions for:
- **Memory Barriers:** Abstracting weak vs. strong memory ordering for synchronization primitives.
- **Interrupt Routing:** A unified software interface over APIC, GIC, and PLIC.
- **Page Table Management:** Abstracting the radix tree depth and PTE feature flags.
- **Device Discovery:** Abstracting ACPI vs. Device Tree initialization.

## 8. Hardware Dependency Risks

Baking any of the following assumptions into the core logic would violate portability constraints:
- Assuming page sizes are strictly 4KB (AArch64 supports 16KB/64KB).
- Assuming atomic operations imply a full memory barrier (false on AArch64/RISC-V).
- Assuming interrupt controllers are mapped at fixed addresses.
- Assuming IOMMUs are universally available (they are often missing on embedded edge devices).
