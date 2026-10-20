#include "../include/numa.h"

#define MAX_TRACKED_CPUS 64

struct numa_mem_range {
    uint64_t base;
    uint64_t length;
    uint32_t node_id;
};

struct numa_lapic_entry {
    uint32_t lapic_id;
    uint32_t node_id;
};

static numa_node_t nodes[MAX_NUMA_NODES];
static uint32_t active_nodes = 0;

static numa_node_t staged_nodes[MAX_NUMA_NODES];
static uint32_t staged_node_count = 0;

static struct numa_mem_range mem_ranges[MAX_NUMA_MEM_RANGES];
static uint32_t mem_range_count = 0;

static struct numa_lapic_entry lapic_map[MAX_TRACKED_CPUS];
static uint32_t lapic_map_count = 0;

static uint32_t cpu_to_node[MAX_TRACKED_CPUS];
static uint8_t  numa_distances[MAX_NUMA_NODES][MAX_NUMA_NODES];
static bool     srat_committed = false;

extern void print_serial(const char* str);
extern void print_hex(uint64_t val);

static void reset_default_distances(void) {
    for (uint32_t i = 0; i < MAX_NUMA_NODES; i++) {
        for (uint32_t j = 0; j < MAX_NUMA_NODES; j++) {
            numa_distances[i][j] = (i == j) ? NUMA_LOCAL_DISTANCE : NUMA_REMOTE_DISTANCE;
        }
    }
}

void numa_init(void) {
    // Phase 34 / Phase 49: Default to a single UMA fallback node (Node 0)
    // covering all CPUs and physical memory until ACPI SRAT overrides it.
    for (uint32_t i = 0; i < MAX_NUMA_NODES; i++) {
        nodes[i].node_id = i;
        nodes[i].proximity_domain = i;
        nodes[i].start_addr = 0;
        nodes[i].length = 0;
        nodes[i].cpu_count = 0;
        nodes[i].cpu_mask = 0;
    }

    nodes[0].node_id = 0;
    nodes[0].proximity_domain = 0;
    nodes[0].start_addr = 0;
    nodes[0].length = 0xFFFFFFFFFFFFFFFFULL;
    nodes[0].cpu_count = 0;
    nodes[0].cpu_mask = 0;

    active_nodes = 1;
    staged_node_count = 0;
    mem_range_count = 0;
    lapic_map_count = 0;
    srat_committed = false;

    for (uint32_t c = 0; c < MAX_TRACKED_CPUS; c++) {
        cpu_to_node[c] = 0;
    }

    reset_default_distances();

    print_serial("CAELUM NUMA INIT SUCCESS\n");
}

void numa_srat_begin(void) {
    staged_node_count = 0;
    mem_range_count = 0;
    lapic_map_count = 0;
    for (uint32_t i = 0; i < MAX_NUMA_NODES; i++) {
        staged_nodes[i].node_id = i;
        staged_nodes[i].proximity_domain = 0;
        staged_nodes[i].start_addr = 0;
        staged_nodes[i].length = 0;
        staged_nodes[i].cpu_count = 0;
        staged_nodes[i].cpu_mask = 0;
    }
}

uint32_t numa_register_proximity_domain(uint32_t pxm) {
    for (uint32_t i = 0; i < staged_node_count; i++) {
        if (staged_nodes[i].proximity_domain == pxm) {
            return i;
        }
    }
    if (staged_node_count >= MAX_NUMA_NODES) {
        return 0; // Fallback if firmware exposes more than MAX_NUMA_NODES
    }
    uint32_t id = staged_node_count++;
    staged_nodes[id].node_id = id;
    staged_nodes[id].proximity_domain = pxm;
    staged_nodes[id].start_addr = 0;
    staged_nodes[id].length = 0;
    staged_nodes[id].cpu_count = 0;
    staged_nodes[id].cpu_mask = 0;
    return id;
}

void numa_register_lapic(uint32_t lapic_id, uint32_t pxm) {
    uint32_t node_id = numa_register_proximity_domain(pxm);
    for (uint32_t i = 0; i < lapic_map_count; i++) {
        if (lapic_map[i].lapic_id == lapic_id) {
            lapic_map[i].node_id = node_id;
            return;
        }
    }
    if (lapic_map_count < MAX_TRACKED_CPUS) {
        lapic_map[lapic_map_count].lapic_id = lapic_id;
        lapic_map[lapic_map_count].node_id = node_id;
        lapic_map_count++;
    }
}

void numa_register_memory_range(uint32_t pxm, uint64_t base_addr, uint64_t length) {
    if (length == 0) return;
    uint32_t node_id = numa_register_proximity_domain(pxm);

    if (mem_range_count < MAX_NUMA_MEM_RANGES) {
        mem_ranges[mem_range_count].base = base_addr;
        mem_ranges[mem_range_count].length = length;
        mem_ranges[mem_range_count].node_id = node_id;
        mem_range_count++;
    }

    if (staged_nodes[node_id].length == 0) {
        staged_nodes[node_id].start_addr = base_addr;
        staged_nodes[node_id].length = length;
    } else {
        uint64_t cur_start = staged_nodes[node_id].start_addr;
        uint64_t cur_end = cur_start + staged_nodes[node_id].length;
        uint64_t new_end = base_addr + length;
        if (base_addr < cur_start) cur_start = base_addr;
        if (new_end > cur_end) cur_end = new_end;
        staged_nodes[node_id].start_addr = cur_start;
        staged_nodes[node_id].length = cur_end - cur_start;
    }
}

void numa_srat_commit(void) {
    if (staged_node_count == 0) {
        // Malformed or empty SRAT: keep safe single-node UMA fallback
        return;
    }
    for (uint32_t i = 0; i < staged_node_count; i++) {
        nodes[i] = staged_nodes[i];
    }
    active_nodes = staged_node_count;
    srat_committed = true;
    reset_default_distances();
}

static uint32_t find_node_by_pxm(uint32_t pxm) {
    for (uint32_t i = 0; i < active_nodes; i++) {
        if (nodes[i].proximity_domain == pxm) {
            return i;
        }
    }
    return NUMA_NO_NODE;
}

void numa_set_distance_by_pxm(uint32_t src_pxm, uint32_t dst_pxm, uint8_t distance) {
    if (distance < NUMA_LOCAL_DISTANCE) return;
    uint32_t src_node = find_node_by_pxm(src_pxm);
    uint32_t dst_node = find_node_by_pxm(dst_pxm);
    if (src_node >= active_nodes || dst_node >= active_nodes) return;
    if (src_node == dst_node) {
        numa_distances[src_node][dst_node] = NUMA_LOCAL_DISTANCE;
    } else {
        numa_distances[src_node][dst_node] = distance;
    }
}

void numa_register_cpu(uint32_t cpu_id, uint32_t node_id) {
    if (node_id >= active_nodes) {
        node_id = 0;
    }
    if (cpu_id < MAX_TRACKED_CPUS) {
        cpu_to_node[cpu_id] = node_id;
        uint64_t bit = (1ULL << cpu_id);
        if ((nodes[node_id].cpu_mask & bit) == 0) {
            nodes[node_id].cpu_mask |= bit;
            nodes[node_id].cpu_count++;
        }
    }
}

uint32_t numa_get_node_for_lapic(uint32_t lapic_id) {
    for (uint32_t i = 0; i < lapic_map_count; i++) {
        if (lapic_map[i].lapic_id == lapic_id) {
            uint32_t n = lapic_map[i].node_id;
            return (n < active_nodes) ? n : 0;
        }
    }
    return 0;
}

uint32_t numa_get_node_for_cpu(uint32_t cpu_id) {
    if (cpu_id >= MAX_TRACKED_CPUS) return 0;
    uint32_t n = cpu_to_node[cpu_id];
    return (n < active_nodes) ? n : 0;
}

uint32_t numa_node_for_phys_addr(uint64_t phys_addr) {
    for (uint32_t i = 0; i < mem_range_count; i++) {
        uint64_t base = mem_ranges[i].base;
        uint64_t len = mem_ranges[i].length;
        if (phys_addr >= base && (phys_addr - base) < len) {
            uint32_t n = mem_ranges[i].node_id;
            return (n < active_nodes) ? n : 0;
        }
    }
    for (uint32_t i = 0; i < active_nodes; i++) {
        uint64_t base = nodes[i].start_addr;
        uint64_t len = nodes[i].length;
        if (len > 0 && phys_addr >= base && (phys_addr - base) < len) {
            return i;
        }
    }
    return 0;
}

uint8_t numa_get_distance(uint32_t src_node, uint32_t dst_node) {
    if (src_node >= active_nodes || dst_node >= active_nodes) {
        return NUMA_REMOTE_DISTANCE;
    }
    return numa_distances[src_node][dst_node];
}

uint32_t numa_get_node_count(void) {
    return (active_nodes > 0) ? active_nodes : 1;
}

bool numa_is_multi_node(void) {
    return active_nodes > 1;
}

numa_node_t* numa_get_node(uint32_t node_id) {
    if (node_id >= active_nodes) {
        return NULL;
    }
    return &nodes[node_id];
}
