#ifndef SLAB_H
#define SLAB_H

#include <stdint.h>
#include <stddef.h>
#include "sync/spinlock.h"

// Magic number to identify valid slabs
#define SLAB_MAGIC 0xCAE1051AB0000000

struct kmem_cache;

// Slab Header (stored at the beginning of each 4KB page)
struct slab_header {
    uint64_t magic;
    struct kmem_cache* cache;
    uint32_t free_count;
    uint32_t last_scanned;
    struct slab_header* next;
    struct slab_header* prev;
    uint64_t alloc_map[4]; // Supports up to 256 objects
};

// Per-CPU Cache
struct per_cpu_cache {
    // For Phase 32, we will just keep track of local free lists to satisfy the requirement.
    // To avoid locking overhead, per-CPU allocs pop from here first.
    void* freelist;
    uint32_t count;
};

// KMEM Cache Definition
struct kmem_cache {
    char name[32];
    uint32_t object_size;    // Real size including alignment
    uint32_t align;
    uint32_t objects_per_slab;
    
    spinlock_t lock;
    
    // Global slab lists
    struct slab_header* slabs_partial;
    struct slab_header* slabs_full;
    struct slab_header* slabs_free;
    
    // Per-CPU caches (MAX 256 cores)
    struct per_cpu_cache cpu_caches[256];
};

void slab_init(void);

struct kmem_cache* kmem_cache_create(const char* name, size_t size, size_t align);
void* kmem_cache_alloc(struct kmem_cache* cache);
void kmem_cache_free(struct kmem_cache* cache, void* ptr);

#define KMALLOC_MAX_SIZE 2048

void* kmalloc(size_t size);
void kfree(void* ptr);

#endif
