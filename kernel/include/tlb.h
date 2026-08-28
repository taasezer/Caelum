#pragma once
#include <stdint.h>
#include <stddef.h>
#include "vmm.h"

// Invalidate a single page locally (invlpg)
void tlb_invalidate_local(uint64_t vaddr);

// Invalidate all pages locally (reload CR3)
void tlb_invalidate_all_local(void);

// Invalidate a range of pages locally
void tlb_invalidate_range_local(uint64_t vaddr, size_t size);

// Shootdown a range across all CPUs using this vm_space
// If space is NULL, it's assumed to be the kernel space (all CPUs affected)
void tlb_shootdown(vm_space_t* space, uint64_t vaddr, size_t size);


