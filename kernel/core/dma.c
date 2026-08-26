#include "../include/dma.h"
#include "../include/pmm.h"

extern uint64_t hhdm_offset;
extern void print_serial(const char* str);

void* dma_alloc(size_t size, uint32_t flags, uintptr_t* out_phys) {
    if (size == 0 || size > 4096) {
        // Phase 33 explicitly limits to 4KB as we lack a higher-order buddy allocator.
        return NULL;
    }

    if (!out_phys) {
        return NULL;
    }

    if (flags & ~DMA_FLAG_32BIT) {
        // Reject any unknown or unsupported flags (e.g., unsupported cache coherency requests)
        // to prevent silent failure where the caller thinks they got WC/UC but got WB.
        return NULL;
    }

    // Allocate 1 physical page
    void* phys = pmm_alloc();
    if (!phys) {
        return NULL;
    }

    uintptr_t phys_addr = (uintptr_t)phys;

    // Validate addressing constraints
    if (flags & DMA_FLAG_32BIT) {
        if (phys_addr >= 0x100000000ULL) {
            // Memory is beyond 4GB, but device requires 32-bit DMA.
            // Since we have no memory zones in PMM yet, we must gracefully fail 
            // rather than hand the device an unusable/truncated address.
            pmm_free(phys);
            return NULL;
        }
    }

    *out_phys = phys_addr;
    
    // HHDM Virtual Address
    void* virt = (void*)(hhdm_offset + phys_addr);

    // Zero the memory to prevent data leaks (critical security requirement)
    uint8_t* byte_ptr = (uint8_t*)virt;
    for (size_t i = 0; i < 4096; i++) {
        byte_ptr[i] = 0;
    }

    return virt;
}

void dma_free(void* virt, size_t size) {
    if (!virt || size == 0 || size > 4096) {
        print_serial("KERNEL PANIC: Invalid dma_free size/ptr!\n");
        while(1);
    }

    uint64_t vaddr = (uint64_t)virt;
    if (vaddr < hhdm_offset) {
        print_serial("KERNEL PANIC: dma_free called on non-HHDM pointer!\n");
        while(1);
    }

    // Must be page-aligned
    if ((vaddr & 0xFFF) != 0) {
        print_serial("KERNEL PANIC: dma_free called on unaligned pointer!\n");
        while(1);
    }

    uint64_t phys_addr = vaddr - hhdm_offset;
    pmm_free((void*)phys_addr);
}


