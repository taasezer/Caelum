#ifndef CAELUM_DMA_H
#define CAELUM_DMA_H

#include <stdint.h>
#include <stddef.h>

#define DMA_FLAG_32BIT (1 << 0)

// Allocates a physically contiguous region of memory for DMA.
// In Phase 33, this is strictly limited to 4096 bytes (1 page) max.
// Returns the HHDM virtual address, and populates out_phys with the physical address.
void* dma_alloc(size_t size, uint32_t flags, uintptr_t* out_phys);

// Frees a previously allocated DMA region.
void dma_free(void* virt, size_t size);

#endif // CAELUM_DMA_H
