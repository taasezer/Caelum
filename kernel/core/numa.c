#include "../include/numa.h"

static numa_node_t nodes[MAX_NUMA_NODES];
static uint32_t active_nodes = 0;

extern void print_serial(const char* str);
extern void print_hex(uint64_t val);

void numa_init(void) {
    // For Phase 34 limited implementation, we assume a single UMA node (Node 0)
    // that encapsulates all CPUs and all physical memory.
    nodes[0].node_id = 0;
    nodes[0].start_addr = 0;
    nodes[0].length = 0xFFFFFFFFFFFFFFFFULL; // Covers all physical memory
    nodes[0].cpu_count = 0; // CPUs will be logically attached by smp.c when starting
    
    active_nodes = 1;

    print_serial("CAELUM NUMA INIT SUCCESS\n");
}

numa_node_t* numa_get_node(uint32_t node_id) {
    if (node_id >= active_nodes) {
        return NULL;
    }
    return &nodes[node_id];
}
