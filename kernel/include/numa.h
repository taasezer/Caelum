#ifndef NUMA_H
#define NUMA_H

#include <stdint.h>
#include <stddef.h>

#define MAX_NUMA_NODES 16

typedef struct numa_node {
    uint32_t node_id;
    uint64_t start_addr;
    uint64_t length;
    uint32_t cpu_count;
} numa_node_t;

void numa_init(void);
numa_node_t* numa_get_node(uint32_t node_id);

#endif // NUMA_H
