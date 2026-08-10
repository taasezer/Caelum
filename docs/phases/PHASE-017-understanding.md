# PHASE-017-understanding

## Objective
Implement ACPI (Advanced Configuration and Power Interface) and Hardware Discovery. The kernel must parse firmware-provided tables to discover the hardware topology, including CPUs, interrupt controllers, timers, NUMA domains, and PCI roots.

## Scope
- Retrieve the RSDP (Root System Description Pointer) via the Limine RSDP request.
- Parse the XSDT (Extended System Description Table) or RSDT (Root System Description Table).
- Discover CPUs and Interrupt Controllers by parsing the MADT (Multiple APIC Description Table).
- Discover Timers by parsing the HPET (High Precision Event Timer) table and MADT.
- Discover NUMA topology by parsing the SRAT (System Resource Affinity Table), if available.
- Discover PCI roots by parsing the MCFG (Memory Mapped Configuration Space Base Address Description Table), if available.
- Execute strictly within the established C/Assembly bootstrap boundary. Do not implement full device drivers or memory managers; only parse and discover.

## Dependencies
- Phase 16 (Early Memory Initialization and HHDM mapping).
- Limine boot protocol (`limine.h`).

## Requirements
- Issue a Limine RSDP request.
- Parse the RSDP to find the RSDT/XSDT.
- Iterate over the RSDT/XSDT entries.
- Identify the MADT, HPET, SRAT, and MCFG tables by their signatures.
- Output the discovery of each hardware component to the serial port to mechanically prove successful discovery.
- Do not introduce large scale driver frameworks.

## Architecture
- `kernel/arch/x86_64/acpi.c`: C module to parse the RSDP and enumerate ACPI tables.
- `kernel/arch/x86_64/acpi.h`: Header for `acpi.c`.
- `kernel/arch/x86_64/early_mem.c`: Will call `acpi_init()` after memory initialization is complete, as ACPI parsing requires HHDM to access table memory.

## Testing Strategy
- Compile and link `acpi.c` into the kernel ELF.
- Run QEMU.
- Verify that `CAELUM ACPI INIT SUCCESS` is outputted to the serial port.
- Verify discovery prints for MADT, HPET, and MCFG (QEMU/OVMF provides these).

## Exit Criteria
- [ ] Problem is understood
- [ ] Requirements are defined
- [ ] ACPI table discovery implemented
- [ ] CPU and interrupt controller discovery (MADT) implemented
- [ ] Timer discovery (HPET/MADT) implemented
- [ ] NUMA topology (SRAT) implemented (where available)
- [ ] PCI root (MCFG) implemented (where available)
- [ ] QEMU verification executed
- [ ] Phase Scope Lock maintained
- [ ] Exit criteria satisfied
