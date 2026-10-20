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

struct acpi_srat {
    struct acpi_header header;
    uint32_t table_revision;
    uint64_t reserved;
} __attribute__((packed));

struct srat_subtable_header {
    uint8_t type;
    uint8_t length;
} __attribute__((packed));

struct srat_processor_lapic {
    uint8_t type;
    uint8_t length;
    uint8_t proximity_domain_lo;
    uint8_t apic_id;
    uint32_t flags;
    uint8_t local_sapic_eid;
    uint8_t proximity_domain_hi[3];
    uint32_t clock_domain;
} __attribute__((packed));

struct srat_memory_affinity {
    uint8_t type;
    uint8_t length;
    uint32_t proximity_domain;
    uint16_t reserved1;
    uint32_t base_addr_lo;
    uint32_t base_addr_hi;
    uint32_t length_lo;
    uint32_t length_hi;
    uint32_t reserved2;
    uint32_t flags;
    uint64_t reserved3;
} __attribute__((packed));

struct srat_x2apic_affinity {
    uint8_t type;
    uint8_t length;
    uint16_t reserved1;
    uint32_t proximity_domain;
    uint32_t x2apic_id;
    uint32_t flags;
    uint32_t clock_domain;
    uint32_t reserved2;
} __attribute__((packed));

struct acpi_slit {
    struct acpi_header header;
    uint64_t locality_count;
} __attribute__((packed));

extern void numa_srat_begin(void);
extern void numa_register_lapic(uint32_t lapic_id, uint32_t pxm);
extern void numa_register_memory_range(uint32_t pxm, uint64_t base_addr, uint64_t length);
extern void numa_srat_commit(void);
extern void numa_set_distance_by_pxm(uint32_t src_pxm, uint32_t dst_pxm, uint8_t distance);
extern uint32_t numa_get_node_count(void);

static void parse_srat(struct acpi_srat* srat) {
    if (!srat || srat->header.length < sizeof(struct acpi_srat)) return;
    numa_srat_begin();
    uint8_t* ptr = (uint8_t*)srat + sizeof(struct acpi_srat);
    uint8_t* end = (uint8_t*)srat + srat->header.length;
    while (ptr + sizeof(struct srat_subtable_header) <= end) {
        struct srat_subtable_header* sub = (struct srat_subtable_header*)ptr;
        if (sub->length < sizeof(struct srat_subtable_header) || ptr + sub->length > end) {
            break;
        }
        if (sub->type == 0 && sub->length >= sizeof(struct srat_processor_lapic)) {
            struct srat_processor_lapic* lapic = (struct srat_processor_lapic*)ptr;
            if (lapic->flags & 1) {
                uint32_t pxm = (uint32_t)lapic->proximity_domain_lo |
                               ((uint32_t)lapic->proximity_domain_hi[0] << 8) |
                               ((uint32_t)lapic->proximity_domain_hi[1] << 16) |
                               ((uint32_t)lapic->proximity_domain_hi[2] << 24);
                numa_register_lapic(lapic->apic_id, pxm);
            }
        } else if (sub->type == 1 && sub->length >= sizeof(struct srat_memory_affinity)) {
            struct srat_memory_affinity* mem = (struct srat_memory_affinity*)ptr;
            if (mem->flags & 1) {
                uint64_t base = ((uint64_t)mem->base_addr_hi << 32) | mem->base_addr_lo;
                uint64_t len  = ((uint64_t)mem->length_hi << 32) | mem->length_lo;
                numa_register_memory_range(mem->proximity_domain, base, len);
            }
        } else if (sub->type == 2 && sub->length >= sizeof(struct srat_x2apic_affinity)) {
            struct srat_x2apic_affinity* x2 = (struct srat_x2apic_affinity*)ptr;
            if (x2->flags & 1) {
                numa_register_lapic(x2->x2apic_id, x2->proximity_domain);
            }
        }
        ptr += sub->length;
    }
    numa_srat_commit();
    print_acpi("SRAT NODES DISCOVERED: ");
    print_hex(numa_get_node_count());
}

static void parse_slit(struct acpi_slit* slit) {
    if (!slit || slit->header.length < sizeof(struct acpi_slit)) return;
    uint64_t n = slit->locality_count;
    if (n == 0 || n > 256) return;
    if (sizeof(struct acpi_slit) + (n * n) > slit->header.length) return;
    const uint8_t* matrix = (const uint8_t*)slit + sizeof(struct acpi_slit);
    for (uint32_t i = 0; i < (uint32_t)n; i++) {
        for (uint32_t j = 0; j < (uint32_t)n; j++) {
            numa_set_distance_by_pxm(i, j, matrix[i * n + j]);
        }
    }
}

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

    struct acpi_slit* deferred_slit = NULL;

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
            while (ptr + sizeof(struct madt_record_header) <= end) {
                struct madt_record_header* record = (struct madt_record_header*)ptr;
                if (record->length < sizeof(struct madt_record_header) || ptr + record->length > end) {
                    break;
                }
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
            parse_srat((struct acpi_srat*)table);
        } else if (strncmp(table->signature, "SLIT", 4) == 0) {
            print_acpi("FOUND SLIT\n");
            deferred_slit = (struct acpi_slit*)table;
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

    if (deferred_slit) {
        parse_slit(deferred_slit);
    }

    print_acpi("CAELUM ACPI INIT SUCCESS\n");
}
