#include <stdint.h>
#include <stddef.h>
#include "../../../limine/limine.h"

// RSDP request
__attribute__((used, section(".limine_reqs")))
volatile struct limine_rsdp_request rsdp_request = {
    .id = LIMINE_RSDP_REQUEST,
    .revision = 0
};

extern uint64_t hhdm_offset; // From early_mem.c

uint64_t lapic_addr = 0;

static inline void outb_acpi(uint16_t port, uint8_t val) {
    __asm__ volatile ( "outb %0, %1" : : "a"(val), "Nd"(port) );
}

static void print_acpi(const char* str) {
    while (*str) {
        outb_acpi(0x3f8, *str++);
    }
}

static void print_hex(uint64_t val) {
    const char* hex = "0123456789ABCDEF";
    char buf[17];
    buf[16] = '\0';
    for (int i = 15; i >= 0; i--) {
        buf[i] = hex[val & 0xF];
        val >>= 4;
    }
    print_acpi("0x");
    print_acpi(buf);
    print_acpi("\n");
}

struct acpi_rsdp {
    char signature[8];
    uint8_t checksum;
    char oemid[6];
    uint8_t revision;
    uint32_t rsdt_address;
    uint32_t length;
    uint64_t xsdt_address;
    uint8_t ext_checksum;
    uint8_t reserved[3];
} __attribute__((packed));

struct acpi_header {
    char signature[4];
    uint32_t length;
    uint8_t revision;
    uint8_t checksum;
    char oemid[6];
    char oem_table_id[8];
    uint32_t oem_revision;
    uint32_t creator_id;
    uint32_t creator_revision;
} __attribute__((packed));

struct madt_header {
    struct acpi_header header;
    uint32_t local_apic_address;
    uint32_t flags;
} __attribute__((packed));

struct madt_record_header {
    uint8_t type;
    uint8_t length;
} __attribute__((packed));

struct madt_local_apic {
    struct madt_record_header header;
    uint8_t acpi_processor_id;
    uint8_t apic_id;
    uint32_t flags;
} __attribute__((packed));

struct madt_io_apic {
    struct madt_record_header header;
    uint8_t io_apic_id;
    uint8_t reserved;
    uint32_t io_apic_address;
    uint32_t global_system_interrupt_base;
} __attribute__((packed));

struct hpet_table {
    struct acpi_header header;
    uint32_t hardware_rev_id;
    uint8_t address_space_id;
    uint8_t register_bit_width;
    uint8_t register_bit_offset;
    uint8_t reserved;
    uint64_t address;
    uint8_t hpet_number;
    uint16_t minimum_tick;
    uint8_t page_protection;
} __attribute__((packed));

struct mcfg_allocation {
    uint64_t base_address;
    uint16_t pci_segment_group_number;
    uint8_t start_bus_number;
    uint8_t end_bus_number;
    uint32_t reserved;
} __attribute__((packed));

struct mcfg_table {
    struct acpi_header header;
    uint64_t reserved;
    // Followed by an array of struct mcfg_allocation
} __attribute__((packed));

static int strncmp(const char* s1, const char* s2, size_t n) {
    while (n && *s1 && (*s1 == *s2)) {
        ++s1;
        ++s2;
        --n;
    }
    if (n == 0) return 0;
    return (*(unsigned char *)s1 - *(unsigned char *)s2);
}

void acpi_init(void) {
    if (rsdp_request.response == NULL) {
        print_acpi("NO RSDP RESPONSE\n");
        return;
    }

    print_acpi("HHDM OFFSET: ");
    print_hex(hhdm_offset);

    struct acpi_rsdp* rsdp = (struct acpi_rsdp*)((uint64_t)rsdp_request.response->address + hhdm_offset);
    if (!rsdp) {
        print_acpi("RSDP POINTER NULL\n");
        return;
    }
    
    // Check RSDP signature "RSD PTR "
    if (strncmp(rsdp->signature, "RSD PTR ", 8) != 0) {
        print_acpi("INVALID RSDP SIGNATURE\n");
        return;
    }

    struct acpi_header* sdt;
    int entries;
    int use_xsdt = (rsdp->revision >= 2 && rsdp->xsdt_address != 0);

    if (use_xsdt) {
        print_acpi("FOUND XSDT\n");
        sdt = (struct acpi_header*)(rsdp->xsdt_address + hhdm_offset);
        entries = (sdt->length - sizeof(struct acpi_header)) / 8;
    } else {
        print_acpi("FOUND RSDT\n");
        sdt = (struct acpi_header*)((uint64_t)rsdp->rsdt_address + hhdm_offset);
        entries = (sdt->length - sizeof(struct acpi_header)) / 4;
    }

    for (int i = 0; i < entries; i++) {
        struct acpi_header* table;
        if (use_xsdt) {
            uint64_t* ptrs = (uint64_t*)((uint8_t*)sdt + sizeof(struct acpi_header));
            table = (struct acpi_header*)(ptrs[i] + hhdm_offset);
        } else {
            uint32_t* ptrs = (uint32_t*)((uint8_t*)sdt + sizeof(struct acpi_header));
            table = (struct acpi_header*)((uint64_t)ptrs[i] + hhdm_offset);
        }

        if (strncmp(table->signature, "APIC", 4) == 0) {
            print_acpi("FOUND MADT (APIC)\n");
            struct madt_header* madt = (struct madt_header*)table;
            lapic_addr = madt->local_apic_address;
            uint8_t* ptr = (uint8_t*)madt + sizeof(struct madt_header);
            uint8_t* end = (uint8_t*)madt + madt->header.length;
            while (ptr < end) {
                struct madt_record_header* record = (struct madt_record_header*)ptr;
                if (record->type == 0) {
                    struct madt_local_apic* lapic = (struct madt_local_apic*)record;
                    if (lapic->flags & 1) { // Enabled
                        print_acpi("FOUND CPU LAPIC ID: ");
                        print_hex(lapic->apic_id);
                    }
                } else if (record->type == 1) {
                    struct madt_io_apic* ioapic = (struct madt_io_apic*)record;
                    print_acpi("FOUND I/O APIC ID: ");
                    print_hex(ioapic->io_apic_id);
                    print_acpi("I/O APIC ADDR: ");
                    print_hex(ioapic->io_apic_address);
                }
                ptr += record->length;
            }
        } else if (strncmp(table->signature, "HPET", 4) == 0) {
            print_acpi("FOUND HPET\n");
            struct hpet_table* hpet = (struct hpet_table*)table;
            print_acpi("HPET BASE ADDR: ");
            print_hex(hpet->address);
        } else if (strncmp(table->signature, "SRAT", 4) == 0) {
            print_acpi("FOUND SRAT\n");
        } else if (strncmp(table->signature, "MCFG", 4) == 0) {
            print_acpi("FOUND MCFG\n");
            struct mcfg_table* mcfg = (struct mcfg_table*)table;
            int entries = (mcfg->header.length - sizeof(struct mcfg_table)) / sizeof(struct mcfg_allocation);
            struct mcfg_allocation* allocs = (struct mcfg_allocation*)((uint8_t*)mcfg + sizeof(struct mcfg_table));
            for (int j = 0; j < entries; j++) {
                print_acpi("PCI SEGMENT BASE: ");
                print_hex(allocs[j].base_address);
            }
        }
    }

    print_acpi("CAELUM ACPI INIT SUCCESS\n");
}
