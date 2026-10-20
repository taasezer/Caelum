#ifndef NUMA_H
#define NUMA_H

#include <stdint.h>
#include <stddef.h>
#include <stdbool.h>

#define MAX_NUMA_NODES       16
#define MAX_NUMA_MEM_RANGES  64
#define NUMA_NO_NODE         0xFFFFFFFFU

#define NUMA_LOCAL_DISTANCE  10
#define NUMA_REMOTE_DISTANCE 20

typedef struct numa_node {
    uint32_t node_id;
    uint32_t proximity_domain;
    uint64_t start_addr;
    uint64_t length;
    uint32_t cpu_count;
    uint64_t cpu_mask;
} numa_node_t;

void numa_init(void);
numa_node_t* numa_get_node(uint32_t node_id);
uint32_t numa_get_node_count(void);

// Phase 49: ACPI SRAT / SLIT topology registration
void numa_srat_begin(void);
uint32_t numa_register_proximity_domain(uint32_t pxm);
void numa_register_lapic(uint32_t lapic_id, uint32_t pxm);
void numa_register_memory_range(uint32_t pxm, uint64_t base_addr, uint64_t length);
void numa_srat_commit(void);
void numa_set_distance_by_pxm(uint32_t src_pxm, uint32_t dst_pxm, uint8_t distance);
void numa_register_cpu(uint32_t cpu_id, uint32_t node_id);

// Phase 49: Topology & locality queries
uint32_t numa_get_node_for_lapic(uint32_t lapic_id);
uint32_t numa_get_node_for_cpu(uint32_t cpu_id);
uint32_t numa_node_for_phys_addr(uint64_t phys_addr);
uint8_t  numa_get_distance(uint32_t src_node, uint32_t dst_node);
bool     numa_is_multi_node(void);

#endif // NUMA_H
