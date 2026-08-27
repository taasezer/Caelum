# Phase 34: NUMA Architecture (Understanding)

## Objective
The goal of Phase 34 is to define the Non-Uniform Memory Access (NUMA) architecture for the Caelum kernel. In multi-socket or advanced multi-chip module systems (e.g., AMD EPYC), CPUs and memory controllers are grouped into "NUMA nodes." Accessing memory attached to a local node is significantly faster than accessing memory attached to a remote node. The kernel must be architected to understand this topology to optimize memory allocations, cache structures, and CPU scheduling.

## Exact Phase 34 Requirements (from PHASES.md)
Define:
- NUMA nodes
- node-local allocation
- CPU/node affinity
- remote memory
- migration
- NUMA-aware caches

*Note: "The first implementation may be limited. The architecture must not prevent expansion."*

## Dependencies & Interactions
- **Phase 17 (ACPI & Hardware Discovery)**: SRAT (System Resource Affinity Table) and SLIT (System Locality Information Table) parsing must be conceptually introduced to discover NUMA topology.
- **Phase 31 (PMM)**: The PMM currently maintains a single, global bitmap representing all physical memory. To support NUMA, the PMM must be conceptually partitioned so that physical frames can be associated with, and allocated from, specific NUMA nodes.
- **Phase 32 (Kernel Heap)**: The Slab allocator utilizes per-CPU caches, which inherently provide some NUMA locality if the underlying slab allocations are node-aware.
- **Phase 33 (DMA)**: DMA allocations might eventually need node affinity (e.g., a PCIe NIC attached to Node 1 should ideally use DMA buffers from Node 1), but this is deferred.

## Implementation Boundaries (Explicitly Out of Scope)
- **Phase 35-39 (Virtual Memory)**: NUMA-aware demand paging (e.g., AutoNUMA balancing) is entirely out of scope.
- **Migration Engine**: Page migration mechanisms (moving physical pages between nodes while updating page tables) will be *defined* but not implemented, as the VM subsystem does not yet exist.
- **Full SRAT Parsing**: While the architecture requires it, the first implementation will define a "UMA" (Uniform Memory Access) fallback (a single Node 0 containing all CPUs and memory) to satisfy the "limited first implementation" clause without requiring complex ACPI SRAT/SLIT parsing right now.

## Architectural Considerations
1. **NUMA Nodes**: 
   - A `struct numa_node` will be defined containing its ID, the range of physical memory it owns, a reference to its specific PMM bitmap/allocator, and a list of logical CPUs belonging to it.
2. **Node-Local Allocation**: 
   - The PMM API will be expanded conceptually to support `pmm_alloc_node(node_id)`.
3. **CPU/Node Affinity**:
   - `smp.c` structures (`cpu_local_data`) must be expanded to include the `numa_node_id` the CPU belongs to.
4. **Remote Memory (Fallback)**:
   - If a local node's memory is exhausted, the allocator must fall back to remote nodes based on distance (SLIT table).
5. **NUMA-Aware Caches**:
   - The Kernel Heap (Phase 32) will be defined such that when a per-CPU cache refills from the global slab, the slab allocator requests frames from the local CPU's NUMA node.

## Proposed Minimal Architecture
Since QEMU's default `q35` machine model is UMA unless specifically configured with multiple `vNUMA` nodes, the primary implementation will establish the architectural *interfaces* for NUMA while defaulting to a single-node (Node 0) architecture that encompasses all CPUs and memory.

- `kernel/include/numa.h`: Defines the structures and constants.
- `kernel/core/numa.c`: Manages the nodes array.

## Exit Criteria
1. Define the NUMA architectural decisions in an ADR (`ADR-0011-numa-architecture.md`).
2. Implement the `numa.h` interfaces and a dummy/UMA-fallback implementation in `numa.c` that creates Node 0.
3. Update `cpu_local_data` to store `node_id`.
4. Ensure PMM can theoretically associate memory with Node 0.
5. Validate that Phase 31 (PMM) and Phase 32 (Slab) guarantees remain intact without performance regressions.
