# Boot Contract

This document strictly defines the interface between the system firmware (or intermediate bootloader) and the Caelum Kernel. As established in `ADR-0003`, Caelum utilizes the **Limine Boot Protocol** to abstract legacy firmware quirks and guarantee a unified, natively 64-bit execution environment across x86_64, AArch64, and RISC-V architectures.

## 1. Kernel Image Format
- **Format:** The kernel must be compiled as a standard **64-bit ELF** (Executable and Linkable Format).
- **Position Independence:** The kernel may be compiled as a Position Independent Executable (PIE) to support early Kernel Address Space Layout Randomization (KASLR), or statically linked to a higher-half virtual address (e.g., `0xffffffff80000000`).

## 2. Entry Point
- **Symbol:** `_start`
- **Execution State:**
  - **Architecture:** Natively 64-bit.
  - **x86_64:** Long Mode is active (Ring 0).
  - **AArch64:** Exception Level 1 (EL1) or EL2.
  - **RISC-V:** Supervisor mode (S-mode).
- **Memory Management:** Paging is already enabled by the bootloader. An identity map of lower physical memory and a higher-half map of the kernel is active.
- **Interrupts:** Masked/disabled at entry.
- **Stack:** A valid, bootloader-provided stack is established prior to `_start`.

## 3. Handoff Structures
The bootloader passes information to the kernel via tagged, memory-resident request/response structures. The kernel defines "Requests" in its `.data` section, and the bootloader overwrites them with "Responses" before executing `_start`.

### 3.1 Memory Map
- **Structure:** Array of memory region descriptors.
- **Information:** Identifies physical memory ranges as Usable, Reserved, ACPI Reclaimable, ACPI NVS, Bad Memory, Bootloader Reclaimable, or Kernel/Modules.
- **Contract:** The kernel must not overwrite Reserved, ACPI, or Bad memory. Bootloader Reclaimable memory must be preserved until the kernel has finished parsing handoff data.

### 3.2 Command Line
- **Structure:** A null-terminated UTF-8 string pointer.
- **Information:** Kernel parameters defined in the bootloader configuration file (e.g., `init=/sbin/init earlyprintk=serial`).

### 3.3 Framebuffer
- **Structure:** Array of framebuffer descriptors.
- **Information:** Provides the physical address, width, height, pitch, and bits-per-pixel (BPP) of the active graphical framebuffer initialized by the firmware.
- **Contract:** Replaces legacy VGA text mode. The kernel is responsible for implementing font rendering (PSF) onto this pixel buffer.

### 3.4 ACPI (Advanced Configuration and Power Interface)
- **Structure:** Pointer to the RSDP (Root System Description Pointer).
- **Information:** V1.0 or V2.0+ RSDP address.
- **Contract:** The kernel parses this to discover hardware topologies (APIC, NUMA, PCI PCIe ECAM).

### 3.5 Boot Modules
- **Structure:** Array of file descriptors loaded from the boot medium.
- **Information:** Pointers to the physical memory location of external files (e.g., initial ramdisks, microcode, early drivers).
- **Contract:** The kernel must map and parse these modules before reclaiming bootloader memory.

### 3.6 Initramfs
- **Contract:** The initial ramdisk is passed exactly as a "Boot Module". The kernel parses the boot module list and identifies the initramfs via its string identifier.

### 3.7 Random Seed
- **Structure:** Pointer to a cryptographic byte array.
- **Information:** High-entropy random data collected by the firmware (e.g., UEFI RNG protocol) or bootloader.
- **Contract:** Used exclusively to seed the kernel's early PRNG for memory randomization (KASLR) and cryptographic initializers before hardware RNG drivers (like `virtio-rng` or RDRAND) are initialized.

### 3.8 Firmware Information (SMBIOS)
- **Structure:** Pointers to SMBIOS 32-bit and 64-bit entry points.
- **Information:** Hardware manufacturer, BIOS version, chassis type.
- **Contract:** Used for hardware quirks and telemetry.

## Implementation Deferral
The exact C/Rust/Zig struct definitions for these tags are explicitly deferred to the language selection phase. This document serves as the absolute architectural specification of the state Caelum expects upon boot.
