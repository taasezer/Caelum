#ifndef PMM_H
#define PMM_H

#include <stdint.h>
#include <stddef.h>

void pmm_init(void);
void* pmm_alloc(void);
void* pmm_alloc_node(uint32_t node_id);
void pmm_free(void* phys_addr);

#endif // PMM_H
