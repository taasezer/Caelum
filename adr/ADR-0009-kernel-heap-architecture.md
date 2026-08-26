# ADR 0009: Kernel Heap Architecture

## Status
Accepted (Phase 32)

## Context
Phase 32 requires the implementation of a kernel heap (`kmalloc`, `kfree`) using a slab/slub-like allocator with object caches and per-CPU caches. Since Caelum does not utilize a global `struct page` array to save memory footprint (conforming to our constraint `CON-MEM-01`), we must define a mechanism for `kfree(ptr)` to rapidly identify the slab and cache associated with an arbitrary pointer without O(1) external metadata lookup.

## Decision
1. **Slab Allocation Strategy**: We will implement a Slab Allocator where each slab is backed by a single 4KB contiguous physical frame requested from the Physical Page Allocator (PMM).
2. **In-Page Metadata**: The slab metadata (`struct slab_header`) will be stored exclusively at the very beginning of the 4KB frame (offset 0). All allocated objects within that slab will follow immediately after the header. 
3. **Pointer Resolution**: `kfree(ptr)` will deduce the location of the slab header by applying a 4KB alignment mask to the pointer: `(uint64_t)ptr & ~0xFFF`. 
4. **Bitmap Freelist State (`alloc_map`)**: Instead of storing the free list inside the unallocated objects themselves, the allocator state will be tracked in a strictly bounded `uint64_t alloc_map[4]` bitmask situated securely inside the `slab_header`. This natively prevents object buffer overflows from corrupting the free list, guarantees O(1) double-free detection, and prevents arbitrary execution vulnerabilities.
5. **Magic Number Validation**: To prevent arbitrary memory corruption if `kfree` is called on a non-slab pointer or a raw PMM frame, the `slab_header` will contain a strictly verified 64-bit magic number (`0xCAE1051AB0000000`). If the magic number does not match, the system will panic or safely reject the free.
6. **Per-CPU Caching Strategy**: To fulfill the requirement for per-CPU caches, `kmem_cache` structures will maintain an array of `struct per_cpu_cache` indexed by CPU ID (retrieved via `GS.base`). Initial implementations may pass through to the global spinlock-protected slab lists, but the API boundary will securely support future lockless LIFO per-CPU magazines.

## Rationale
- **Memory Footprint**: A global `struct page` array for 4GB of RAM requires ~16MB of contiguous physical memory. By placing metadata within the slab itself, we eliminate this overhead entirely, scaling dynamically only with the memory actively used by the heap.
- **Performance**: Bitwise masking (`& ~0xFFF`) is a single instruction, making slab resolution significantly faster than a global array lookup and cache-friendlier since the metadata is physically adjacent to the allocated objects.

## Consequences
- **Maximum Object Size**: Since the metadata consumes space at the beginning of the 4KB page, the maximum standard slab object size is slightly less than 4096 bytes (e.g., 2048 bytes). Allocations larger than this limit must bypass the slab allocator and either use contiguous PMM allocations directly or fail gracefully until a higher-order allocator is implemented.
- **Metadata Corruption**: Buffer underflows on the first object in a slab could corrupt the `slab_header`. This mandates strict bounds checking or the future use of redzones during debugging.
