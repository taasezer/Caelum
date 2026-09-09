#include "../include/paging.h"
#include "../include/pmm.h"
#include "../include/vmm.h"
#include <stddef.h>

extern uint64_t hhdm_offset;
static uint64_t kernel_pml4_phys = 0;

void paging_init(void) {
    uint64_t cr3;
    __asm__ volatile ("mov %%cr3, %0" : "=r"(cr3));
    // CR3 contains the physical address of the kernel PML4 (lower 12 bits might be flags but usually 0 for PML4 base)
    kernel_pml4_phys = cr3 & PAGE_MASK;
}

uint64_t paging_create_pml4(void) {
    if (!kernel_pml4_phys) {
        return 0;
    }
    
    void* phys = pmm_alloc();
    if (!phys) {
        return 0; // OOM
    }
    
    // pmm_alloc returns a zeroed page, so the lower 256 entries (user space) are already empty.
    
    uint64_t* new_pml4 = (uint64_t*)((uint64_t)phys + hhdm_offset);
    uint64_t* k_pml4 = (uint64_t*)(kernel_pml4_phys + hhdm_offset);
    
    // Copy the top 256 entries (indices 256-511) to map the kernel and HHDM
    for (int i = 256; i < 512; i++) {
        new_pml4[i] = k_pml4[i];
    }
    
    return (uint64_t)phys;
}

void paging_destroy_pml4(uint64_t pml4_phys) {
    if (!pml4_phys) return;
    uint64_t* pml4 = (uint64_t*)(pml4_phys + hhdm_offset);
    
    // Only free the user half (indices 0-255)
    for (int i = 0; i < 256; i++) {
        if (pml4[i] & PTE_PRESENT) {
            uint64_t pdpt_phys = pml4[i] & PAGE_MASK;
            uint64_t* pdpt = (uint64_t*)(pdpt_phys + hhdm_offset);
            
            for (int j = 0; j < 512; j++) {
                if (pdpt[j] & PTE_PRESENT) {
                    uint64_t pd_phys = pdpt[j] & PAGE_MASK;
                    uint64_t* pd = (uint64_t*)(pd_phys + hhdm_offset);
                    
                    for (int k = 0; k < 512; k++) {
                        if (pd[k] & PTE_PRESENT) {
                            if (!(pd[k] & (1ULL << 7))) { // Not a huge page
                                uint64_t pt_phys = pd[k] & PAGE_MASK;
                                extern void pmm_free(void* phys_addr);
                                pmm_free((void*)pt_phys);
                            }
                        }
                    }
                    extern void pmm_free(void* phys_addr);
                    pmm_free((void*)pd_phys);
                }
            }
            extern void pmm_free(void* phys_addr);
            pmm_free((void*)pdpt_phys);
        }
    }
    
    extern void pmm_free(void* phys_addr);
    pmm_free((void*)pml4_phys);
}

static uint64_t convert_flags(uint32_t vm_flags) {
    if (vm_flags == VM_PROT_NONE) return 0;
    uint64_t pte_flags = PTE_PRESENT;
    if (vm_flags & VM_PROT_WRITE) {
        pte_flags |= PTE_WRITABLE;
    }
    if (vm_flags & VM_PROT_USER) {
        pte_flags |= PTE_USER;
    }
    // W^X enforcement and NX bit application
    // If it's not executable, it must have the NX bit set.
    if (!(vm_flags & VM_PROT_EXECUTE)) {
        pte_flags |= PTE_NX;
    }
    return pte_flags;
}

int paging_map(uint64_t pml4_phys, uint64_t vaddr, uint64_t paddr, uint32_t vm_flags) {
    if (!pml4_phys || !is_canonical_address(vaddr) || (vaddr % 4096 != 0) || (paddr % 4096 != 0)) {
        return -1; // Invalid arguments
    }
    
    // Determine if user space constraints apply
    if ((vm_flags & VM_PROT_USER) && !is_user_address(vaddr)) {
        return -2; // Cannot map user permissions in kernel space
    }
    
    uint16_t pml4_idx = (vaddr >> 39) & 0x1FF;
    uint16_t pdpt_idx = (vaddr >> 30) & 0x1FF;
    uint16_t pd_idx   = (vaddr >> 21) & 0x1FF;
    uint16_t pt_idx   = (vaddr >> 12) & 0x1FF;
    
    uint64_t* pml4 = (uint64_t*)(pml4_phys + hhdm_offset);
    
    // Traverse PML4 -> PDPT
    if (!(pml4[pml4_idx] & PTE_PRESENT)) {
        void* new_pdpt = pmm_alloc();
        if (!new_pdpt) return -3; // OOM
        uint64_t* ptr = (uint64_t*)((uint64_t)new_pdpt + hhdm_offset);
        for(int i=0; i<512; i++) ptr[i] = 0;
        pml4[pml4_idx] = (uint64_t)new_pdpt | PTE_PRESENT | PTE_WRITABLE | PTE_USER;
    }
    
    uint64_t pdpt_phys = pml4[pml4_idx] & PAGE_MASK;
    uint64_t* pdpt = (uint64_t*)(pdpt_phys + hhdm_offset);
    
    // Traverse PDPT -> PD
    if (!(pdpt[pdpt_idx] & PTE_PRESENT)) {
        void* new_pd = pmm_alloc();
        if (!new_pd) return -3; // OOM
        uint64_t* ptr = (uint64_t*)((uint64_t)new_pd + hhdm_offset);
        for(int i=0; i<512; i++) ptr[i] = 0;
        pdpt[pdpt_idx] = (uint64_t)new_pd | PTE_PRESENT | PTE_WRITABLE | PTE_USER;
    }
    
    uint64_t pd_phys = pdpt[pdpt_idx] & PAGE_MASK;
    uint64_t* pd = (uint64_t*)(pd_phys + hhdm_offset);
    
    // Traverse PD -> PT
    if (!(pd[pd_idx] & PTE_PRESENT)) {
        void* new_pt = pmm_alloc();
        if (!new_pt) return -3; // OOM
        uint64_t* ptr = (uint64_t*)((uint64_t)new_pt + hhdm_offset);
        for(int i=0; i<512; i++) ptr[i] = 0;
        pd[pd_idx] = (uint64_t)new_pt | PTE_PRESENT | PTE_WRITABLE | PTE_USER;
    }
    
    uint64_t pt_phys = pd[pd_idx] & PAGE_MASK;
    uint64_t* pt = (uint64_t*)(pt_phys + hhdm_offset);
    
    if (pt[pt_idx] & PTE_PRESENT) {
        return -4; // Already mapped
    }
    
    // Set the PT entry
    pt[pt_idx] = paddr | convert_flags(vm_flags);
    
    return 0; // Success
}

int paging_unmap(uint64_t pml4_phys, uint64_t vaddr) {
    if (!pml4_phys || !is_canonical_address(vaddr) || (vaddr % 4096 != 0)) {
        return -1;
    }
    
    uint16_t pml4_idx = (vaddr >> 39) & 0x1FF;
    uint16_t pdpt_idx = (vaddr >> 30) & 0x1FF;
    uint16_t pd_idx   = (vaddr >> 21) & 0x1FF;
    uint16_t pt_idx   = (vaddr >> 12) & 0x1FF;
    
    uint64_t* pml4 = (uint64_t*)(pml4_phys + hhdm_offset);
    if (!(pml4[pml4_idx] & PTE_PRESENT)) return -2; // Not mapped
    
    uint64_t pdpt_phys = pml4[pml4_idx] & PAGE_MASK;
    uint64_t* pdpt = (uint64_t*)(pdpt_phys + hhdm_offset);
    if (!(pdpt[pdpt_idx] & PTE_PRESENT)) return -2;
    
    uint64_t pd_phys = pdpt[pdpt_idx] & PAGE_MASK;
    uint64_t* pd = (uint64_t*)(pd_phys + hhdm_offset);
    if (!(pd[pd_idx] & PTE_PRESENT)) return -2;
    
    uint64_t pt_phys = pd[pd_idx] & PAGE_MASK;
    uint64_t* pt = (uint64_t*)(pt_phys + hhdm_offset);
    
    if (!(pt[pt_idx] & PTE_PRESENT)) return -2;
    
    // Clear the mapping
    pt[pt_idx] = 0;
    
    // TLB invalidate is now handled by the TLB subsystem (tlb_shootdown)
    
    return 0;
}

uint64_t paging_get_phys(uint64_t pml4_phys, uint64_t vaddr) {
    if (!pml4_phys || !is_canonical_address(vaddr)) {
        return 0;
    }
    
    uint16_t pml4_idx = (vaddr >> 39) & 0x1FF;
    uint16_t pdpt_idx = (vaddr >> 30) & 0x1FF;
    uint16_t pd_idx   = (vaddr >> 21) & 0x1FF;
    uint16_t pt_idx   = (vaddr >> 12) & 0x1FF;
    
    uint64_t* pml4 = (uint64_t*)(pml4_phys + hhdm_offset);
    if (!(pml4[pml4_idx] & PTE_PRESENT)) return 0;
    
    uint64_t pdpt_phys = pml4[pml4_idx] & PAGE_MASK;
    uint64_t* pdpt = (uint64_t*)(pdpt_phys + hhdm_offset);
    if (!(pdpt[pdpt_idx] & PTE_PRESENT)) return 0;
    
    uint64_t pd_phys = pdpt[pdpt_idx] & PAGE_MASK;
    uint64_t* pd = (uint64_t*)(pd_phys + hhdm_offset);
    // Note: check if it's a huge page here? Phase 36 says NO huge pages, but kernel HHDM uses huge pages!
    if (pd[pd_idx] & (1ULL << 7)) { // PS bit
        // 2MB Huge Page
        uint64_t base_phys = pd[pd_idx] & 0xFFFFFFFE00000ULL;
        uint64_t offset = vaddr & 0x1FFFFF;
        return base_phys + offset;
    }
    if (!(pd[pd_idx] & PTE_PRESENT)) return 0;
    
    uint64_t pt_phys = pd[pd_idx] & PAGE_MASK;
    uint64_t* pt = (uint64_t*)(pt_phys + hhdm_offset);
    if (!(pt[pt_idx] & PTE_PRESENT)) return 0;
    
    uint64_t frame_phys = pt[pt_idx] & PAGE_MASK;
    uint64_t offset = vaddr & PAGE_OFFSET_MASK;
    
    return frame_phys + offset;
}
