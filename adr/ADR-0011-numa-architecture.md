# ADR 0011: NUMA Architecture

## Status
Accepted (Phase 34)

## Context
Phase 34 requires defining the Non-Uniform Memory Access (NUMA) architecture. In modern multi-socket or multi-chip module systems (e.g., AMD EPYC or Intel Xeon), physical memory and CPUs are distributed across multiple "NUMA nodes." Accessing memory on the local node is significantly faster than accessing memory on a remote node. Caelum must be architected to understand this topology to enable local memory allocation, CPU/node affinity, and NUMA-aware kernel caches. 

However, Phase 34 explicitly states: "The first implementation may be limited. The architecture must not prevent expansion."

## Decision
1. **Node Representation**: We define a `numa_node_t` structure that holds the node ID, a list of logical CPUs affiliated with it, and eventually, the bounds of its physical memory.
2. **CPU Affinity**: The `cpu_local_data` structure will be extended to include `numa_node_id`, allowing any running thread or interrupt handler to query its local node in `O(1)` time.
3. **PMM Partitioning Strategy**: The Phase 31 PMM currently uses a single global bitmap and spinlock. To fully implement NUMA, the PMM must eventually be refactored into an array of allocators (one per node), allowing `pmm_alloc_node(node_id)`. For this initial limited implementation, we will establish the API signature but map all physical memory to a single UMA (Uniform Memory Access) fallback node (Node 0).
4. **Fallback and Remote Memory**: When `pmm_alloc_node(node_id)` fails due to node exhaustion, the memory manager will fall back to allocating from remote nodes. The algorithm will eventually rely on the ACPI System Locality Information Table (SLIT) to determine the closest remote node.
5. **Memory Migration**: Active page migration between nodes is heavily dependent on Virtual Memory (Phase 35+) and page-table management, which does not yet exist. Memory migration is formally defined as out of scope for the core NUMA architecture baseline but will be supported by future VM subsystems.
6. **NUMA-Aware Kernel Heap**: The Slab Allocator (Phase 32) will be updated such that when a per-CPU cache requires a new backing physical frame, it requests the memory from the local CPU's NUMA node.

## Rationale
- **Incremental Expansion**: By defining the interfaces (e.g., `numa_node_id`, `pmm_alloc_node`) without immediately implementing full ACPI SRAT parsing or splitting the PMM bitmap, we satisfy the Phase 34 architectural requirement without blocking progress or prematurely over-engineering the memory manager for hardware that QEMU defaults do not emulate.
- **UMA Fallback**: The vast majority of consumer hardware and default VMs are single-node (UMA). Treating the system as having a single "Node 0" provides a fully functional baseline.

## Consequences
- **True NUMA Hardware**: Caelum will boot on true NUMA hardware but will treat all memory and CPUs as belonging to Node 0 until SRAT parsing is implemented in a future phase. Memory allocations will cross NUMA boundaries, leading to sub-optimal latency, but functional correctness is guaranteed.
