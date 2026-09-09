#ifndef PAGING_H
#define PAGING_H

#include <stdint.h>
#include <stdbool.h>

// Hardware PTE flags
#define PTE_PRESENT  (1ULL << 0)
#define PTE_WRITABLE (1ULL << 1)
#define PTE_USER     (1ULL << 2)
#define PTE_NX       (1ULL << 63)

// Page masks
#define PAGE_MASK    0x000FFFFFFFFFF000ULL
#define PAGE_OFFSET_MASK 0x0000000000000FFFULL

/*
 * Initialize paging subsystem.
 * This captures the kernel's boot PML4 from CR3 and saves its physical address.
 */
void paging_init(void);

/*
 * Create a new, blank PML4 for a new address space.
 * It automatically copies the higher-half kernel entries (256-511)
 * from the boot kernel PML4 to ensure the kernel remains mapped.
 * Returns the physical address of the new PML4.
 */
uint64_t paging_create_pml4(void);
void paging_destroy_pml4(uint64_t pml4_phys);

/*
 * Map a 4KB virtual page to a physical frame in the given PML4.
 * Uses VM_PROT_* flags from vmm.h.
 * Allocates intermediate tables (PDPT, PD, PT) via PMM if needed.
 * Returns 0 on success, < 0 on error (e.g., non-canonical, OOM).
 */
int paging_map(uint64_t pml4_phys, uint64_t vaddr, uint64_t paddr, uint32_t vm_flags);

/*
 * Unmap a 4KB virtual page from the given PML4.
 * Does not free the physical frame itself.
 * Returns 0 on success, < 0 if not found or error.
 */
int paging_unmap(uint64_t pml4_phys, uint64_t vaddr);

/*
 * Retrieve the physical address mapped to a given virtual address.
 * Returns 0 if not mapped or on error.
 */
uint64_t paging_get_phys(uint64_t pml4_phys, uint64_t vaddr);

#endif // PAGING_H
