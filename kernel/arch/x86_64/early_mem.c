#include <stdint.h>
#include <stddef.h>
#include "../../../limine/limine.h"

// Define the base revision
LIMINE_BASE_REVISION(3)

// Memory map request
__attribute__((used, section(".limine_reqs")))
volatile struct limine_memmap_request memmap_request = {
    .id = LIMINE_MEMMAP_REQUEST,
    .revision = 0
};

// HHDM request
__attribute__((used, section(".limine_reqs")))
static volatile struct limine_hhdm_request hhdm_request = {
    .id = LIMINE_HHDM_REQUEST,
    .revision = 0
};

// Kernel address request
__attribute__((used, section(".limine_reqs")))
static volatile struct limine_kernel_address_request kernel_address_request = {
    .id = LIMINE_KERNEL_ADDRESS_REQUEST,
    .revision = 0
};

uint64_t hhdm_offset = 0;

static inline void outb(uint16_t port, uint8_t val) {
    __asm__ volatile ( "outb %0, %1" : : "a"(val), "Nd"(port) );
}

void print_serial(const char* str) {
    while (*str) {
        outb(0x3f8, *str++);
    }
}

// Early allocator state
static uint64_t early_alloc_next = 0;
static uint64_t early_alloc_limit = 0;
static size_t current_memmap_idx = 0;

uint64_t os_cr3 = 0;

void* early_alloc_pages(size_t count) {
    uint64_t size = count * 4096;
    
    // If current segment is exhausted, find the next one
    while (early_alloc_next + size > early_alloc_limit) {
        if (memmap_request.response == NULL) {
            print_serial("NO MEMMAP RESPONSE\n");
            return (void*)-1;
        }
        if (current_memmap_idx >= memmap_request.response->entry_count) {
            print_serial("OUT OF USABLE MEMORY\n");
            return (void*)-1;
        }
        
        struct limine_memmap_entry* entry = memmap_request.response->entries[current_memmap_idx++];
        
        if (entry->type == LIMINE_MEMMAP_USABLE) {
            early_alloc_next = entry->base;
            early_alloc_limit = entry->base + entry->length;
            
            // Strictly enforce 4096-byte alignment of physical pages
            if (early_alloc_next % 4096 != 0) {
                early_alloc_next = (early_alloc_next + 4095) & ~4095ULL;
            }
            
            // Skip physical address 0
            if (early_alloc_next == 0) {
                early_alloc_next += 4096;
            }
        }
    }
    
    // Bump allocate
    void* pages = (void*)early_alloc_next;
    early_alloc_next += size;
    
    // Zero the pages using HHDM
    uint64_t* ptr = (uint64_t*)(hhdm_offset + (uint64_t)pages);
    for (uint64_t i = 0; i < (size / 8); i++) {
        ptr[i] = 0;
    }
    
    return pages;
}

void* early_alloc_page(void) {
    return early_alloc_pages(1);
}

uint64_t early_mem_get_alloc_next(void) {
    return early_alloc_next;
}

void early_mem_init(void) {
    if (!LIMINE_BASE_REVISION_SUPPORTED) {
        print_serial("LIMINE BASE REVISION NOT SUPPORTED\n");
        __asm__ volatile ("cli; hlt");
    }

    if (hhdm_request.response != NULL) {
        hhdm_offset = hhdm_request.response->offset;
    } else {
        print_serial("NO HHDM\n");
        __asm__ volatile ("cli; hlt");
    }

    // Ensure kernel and bootloader memory map entries are reserved 
    // (Limine already marks them as non-usable, so our allocator bypasses them)

    // Allocate our own PML4
    void* pml4_phys = early_alloc_page();
    if (pml4_phys == (void*)-1) {
        print_serial("OUT OF MEMORY\n");
        __asm__ volatile ("cli; hlt");
    }

    // Build our own PML4
    uint64_t* pml4 = (uint64_t*)(hhdm_offset + (uint64_t)pml4_phys);
    
    // Allocate PDP for HHDM
    void* hhdm_pdp_phys = early_alloc_page();
    uint64_t* hhdm_pdp = (uint64_t*)(hhdm_offset + (uint64_t)hhdm_pdp_phys);
    
    // Map 4GB of physical memory (4 PDs)
    for (int i = 0; i < 4; i++) {
        void* pd_phys = early_alloc_page();
        uint64_t* pd = (uint64_t*)(hhdm_offset + (uint64_t)pd_phys);
        
        // Fill PD with 512 2MB huge pages
        for (int j = 0; j < 512; j++) {
            uint64_t phys_addr = ((uint64_t)i * 1024 * 1024 * 1024) + ((uint64_t)j * 2 * 1024 * 1024);
            pd[j] = phys_addr | 0x83; // Present, RW, Huge (2MB)
        }
        
        hhdm_pdp[i] = (uint64_t)pd_phys | 0x3; // Present, RW
    }
    
    // Link PDP to PML4 at index 256 (0xFFFF800000000000)
    pml4[256] = (uint64_t)hhdm_pdp_phys | 0x3;
    
    // Copy the Limine PML4 to our own OS-controlled PML4
    uint64_t old_cr3;
    __asm__ volatile ("mov %%cr3, %0" : "=r"(old_cr3));
    uint64_t* old_pml4 = (uint64_t*)(hhdm_offset + (old_cr3 & ~0xFFF));
    pml4[511] = old_pml4[511];

    // Load our new OS-owned CR3
    os_cr3 = (uint64_t)pml4_phys;
    __asm__ volatile ("mov %0, %%cr3" : : "r"(os_cr3));
    
    print_serial("CAELUM MEMORY INIT SUCCESS\n");
}
