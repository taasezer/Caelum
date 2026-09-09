#include "../include/slab.h"
#include "../include/pmm.h"
#include "../arch/x86_64/smp.h"

extern uint64_t hhdm_offset;
extern void print_serial(const char* str);

#define KMALLOC_SIZES_COUNT 8
static const uint32_t kmalloc_sizes[KMALLOC_SIZES_COUNT] = { 16, 32, 64, 128, 256, 512, 1024, 2048 };
static struct kmem_cache kmalloc_caches[KMALLOC_SIZES_COUNT];

// Simple strcpy
static void copy_string(char* dest, const char* src, int max_len) {
    int i = 0;
    while (src[i] && i < max_len - 1) {
        dest[i] = src[i];
        i++;
    }
    dest[i] = '\0';
}

static void cache_init(struct kmem_cache* cache, const char* name, size_t size, size_t align) {
    copy_string(cache->name, name, 32);
    
    // Ensure size is at least large enough to hold the freelist index
    if (size < sizeof(uint32_t)) size = sizeof(uint32_t);
    
    // Apply alignment
    if (align == 0) align = 8;
    if (size % align != 0) {
        size += align - (size % align);
    }
    
    cache->object_size = size;
    cache->align = align;
    
    uint32_t header_size = sizeof(struct slab_header);
    if (header_size % align != 0) {
        header_size += align - (header_size % align);
    }
    
    cache->objects_per_slab = (4096 - header_size) / cache->object_size;
    
    spinlock_init(&cache->lock);
    cache->slabs_partial = NULL;
    cache->slabs_full = NULL;
    cache->slabs_free = NULL;
    
    for (int i = 0; i < 256; i++) {
        cache->cpu_caches[i].freelist = NULL;
        cache->cpu_caches[i].count = 0;
    }
}

void slab_init(void) {
    for (int i = 0; i < KMALLOC_SIZES_COUNT; i++) {
        // Simple itoa for the name would be nice, but we can just use static names
        cache_init(&kmalloc_caches[i], "kmalloc_generic", kmalloc_sizes[i], 8);
    }
    
    print_serial("CAELUM SLAB INIT SUCCESS\n");
}

// Phase 40: Slab Reclaim Test
extern uint64_t slab_reclaim(void);

void test_slab_reclaim(void) {
    extern void print_serial(const char* str);
    extern void print_hex(uint64_t val);
    
    print_serial("[TEST] Running Slab Reclaim Adversarial Test...\n");
    
    struct kmem_cache* cache = kmem_cache_create("test_reclaim_cache", 32, 8);
    
    // Allocate enough objects to force multiple slabs to be allocated
    // 32 byte objects. A 4096 byte slab holds ~126 objects.
    void* objs[300];
    for (int i = 0; i < 300; i++) {
        objs[i] = kmem_cache_alloc(cache);
    }
    
    // We now have at least 3 slabs allocated for this cache.
    // Free the first 2 slabs completely (objects 0 to 255)
    for (int i = 0; i < 256; i++) {
        kfree(objs[i]);
    }
    // Keep the third slab partially occupied (do not free 256-299)
    
    extern uint64_t pmm_free_frames;
    uint64_t initial_frames = pmm_free_frames;
    
    // Trigger reclaim
    uint64_t reclaimed = slab_reclaim();
    
    uint64_t after_frames = pmm_free_frames;
    
    print_serial("[TEST] Reclaimed frames: ");
    print_hex(reclaimed);
    
    if (reclaimed > 0 && after_frames > initial_frames) {
        print_serial("[TEST] SLAB RECLAIM SUCCESS: Empty slabs were released to PMM.\n");
    } else {
        print_serial("[TEST] SLAB RECLAIM FAILURE: Slabs were not reclaimed!\n");
    }
    
    // Clean up
    for (int i = 256; i < 300; i++) {
        kfree(objs[i]);
    }
    // Note: cache destruction is not implemented in Caelum yet, so it leaks the cache struct, which is fine for a test.
}

struct kmem_cache* kmem_cache_create(const char* name, size_t size, size_t align) {
    // For now, if a driver creates a cache, we can just return a generic kmalloc cache
    // that fits the size. In a full SLUB, we would dynamically allocate `kmem_cache`.
    for (int i = 0; i < KMALLOC_SIZES_COUNT; i++) {
        if (kmalloc_caches[i].object_size >= size) {
            return &kmalloc_caches[i];
        }
    }
    return NULL;
}

static void* get_object_ptr(struct slab_header* slab, uint32_t index, struct kmem_cache* cache) {
    uint64_t slab_base = (uint64_t)slab;
    uint32_t header_size = sizeof(struct slab_header);
    if (header_size % cache->align != 0) {
        header_size += cache->align - (header_size % cache->align);
    }
    return (void*)(slab_base + header_size + (index * cache->object_size));
}

void* kmem_cache_alloc(struct kmem_cache* cache) {
    if (!cache) return NULL;
    
    uint64_t flags = spinlock_irq_save();
    spinlock_acquire(&cache->lock);
    
    struct slab_header* slab = cache->slabs_partial;
    if (!slab) {
        slab = cache->slabs_free;
        if (slab) {
            // Move from free to partial
            cache->slabs_free = slab->next;
            if (cache->slabs_free) cache->slabs_free->prev = NULL;
            slab->next = cache->slabs_partial;
            slab->prev = NULL;
            if (cache->slabs_partial) cache->slabs_partial->prev = slab;
            cache->slabs_partial = slab;
        }
    }
    
    if (!slab) {
        // Need to allocate a new physical page from PMM, preferring the local NUMA node
        uint32_t current_node = smp_get_current_node();
        void* phys = pmm_alloc_node(current_node);
        if (phys == (void*)0x0) {
            spinlock_release(&cache->lock);
            spinlock_irq_restore(flags);
            return NULL;
        }
        
        slab = (struct slab_header*)(hhdm_offset + (uint64_t)phys);
        slab->magic = SLAB_MAGIC;
        slab->cache = cache;
        slab->free_count = cache->objects_per_slab;
        slab->last_scanned = 0;
        
        for (int i = 0; i < 4; i++) {
            slab->alloc_map[i] = 0;
        }
        
        // Add to partial list
        slab->next = cache->slabs_partial;
        slab->prev = NULL;
        if (cache->slabs_partial) cache->slabs_partial->prev = slab;
        cache->slabs_partial = slab;
    }
    
    // Allocate object using the bitmap
    uint32_t index = (uint32_t)-1;
    for (uint32_t i = slab->last_scanned; i < cache->objects_per_slab; i++) {
        uint32_t word = i / 64;
        uint32_t bit = i % 64;
        if ((slab->alloc_map[word] & (1ULL << bit)) == 0) {
            slab->alloc_map[word] |= (1ULL << bit);
            slab->last_scanned = i + 1;
            index = i;
            break;
        }
    }
    if (index == (uint32_t)-1) {
        for (uint32_t i = 0; i < slab->last_scanned; i++) {
            uint32_t word = i / 64;
            uint32_t bit = i % 64;
            if ((slab->alloc_map[word] & (1ULL << bit)) == 0) {
                slab->alloc_map[word] |= (1ULL << bit);
                slab->last_scanned = i + 1;
                index = i;
                break;
            }
        }
    }
    
    if (index == (uint32_t)-1) {
        print_serial("KERNEL PANIC: Slab free_count > 0 but no free bits found!\n");
        while(1);
    }
    
    void* obj = get_object_ptr(slab, index, cache);
    slab->free_count--;
    
    // If slab is now full, move to full list
    if (slab->free_count == 0) {
        if (slab->prev) slab->prev->next = slab->next;
        else cache->slabs_partial = slab->next;
        
        if (slab->next) slab->next->prev = slab->prev;
        
        slab->next = cache->slabs_full;
        slab->prev = NULL;
        if (cache->slabs_full) cache->slabs_full->prev = slab;
        cache->slabs_full = slab;
    }
    
    spinlock_release(&cache->lock);
    spinlock_irq_restore(flags);
    
    // Zero out the object before returning to avoid data leaks
    uint8_t* byte_ptr = (uint8_t*)obj;
    for (uint32_t i = 0; i < cache->object_size; i++) {
        byte_ptr[i] = 0;
    }
    
    return obj;
}

void kmem_cache_free(struct kmem_cache* cache, void* ptr) {
    if (!cache || !ptr) return;
    
    uint64_t addr = (uint64_t)ptr;
    struct slab_header* slab = (struct slab_header*)(addr & ~0xFFF);
    
    if (slab->magic != SLAB_MAGIC) {
        // Corrupted or not a slab pointer. Panic in a real OS.
        print_serial("KERNEL PANIC: Invalid magic in kmem_cache_free!\n");
        while(1);
    }
    
    if (slab->cache != cache) {
        print_serial("KERNEL PANIC: Mismatched cache in kmem_cache_free!\n");
        while(1);
    }
    
    uint32_t header_size = sizeof(struct slab_header);
    if (header_size % cache->align != 0) {
        header_size += cache->align - (header_size % cache->align);
    }
    
    uint64_t offset = addr - (uint64_t)slab - header_size;
    
    // Validate offset and alignment to prevent underflow and invalid free
    if (addr < (uint64_t)slab + header_size || (offset % cache->object_size) != 0) {
        print_serial("KERNEL PANIC: Unaligned or invalid pointer in kmem_cache_free!\n");
        while(1);
    }
    
    uint32_t index = offset / cache->object_size;
    if (index >= cache->objects_per_slab) {
        print_serial("KERNEL PANIC: Pointer out of slab bounds in kmem_cache_free!\n");
        while(1);
    }
    
    uint64_t flags = spinlock_irq_save();
    spinlock_acquire(&cache->lock);
    
    uint32_t word = index / 64;
    uint32_t bit = index % 64;
    if ((slab->alloc_map[word] & (1ULL << bit)) == 0) {
        print_serial("KERNEL PANIC: Double free or unallocated pointer in kmem_cache_free!\n");
        while(1);
    }
    
    slab->alloc_map[word] &= ~(1ULL << bit);
    
    bool was_full = (slab->free_count == 0);
    slab->free_count++;
    
    if (was_full) {
        // Move from full to partial
        if (slab->prev) slab->prev->next = slab->next;
        else cache->slabs_full = slab->next;
        
        if (slab->next) slab->next->prev = slab->prev;
        
        slab->next = cache->slabs_partial;
        slab->prev = NULL;
        if (cache->slabs_partial) cache->slabs_partial->prev = slab;
        cache->slabs_partial = slab;
    }
    
    // Now check if it's completely empty. It could be empty if was_full is false, 
    // OR if was_full is true AND objects_per_slab == 1.
    if (slab->free_count == cache->objects_per_slab) {
        // Remove from slabs_partial
        if (slab->prev) slab->prev->next = slab->next;
        else cache->slabs_partial = slab->next;
        
        if (slab->next) slab->next->prev = slab->prev;

        // Phase 40: Move to slabs_free instead of immediately freeing,
        // so that memory is only reclaimed under pressure via slab_reclaim().
        slab->next = cache->slabs_free;
        slab->prev = NULL;
        if (cache->slabs_free) cache->slabs_free->prev = slab;
        cache->slabs_free = slab;
    }
    
    spinlock_release(&cache->lock);
    spinlock_irq_restore(flags);
}

void* kmalloc(size_t size) {
    if (size == 0) return NULL;
    
    for (int i = 0; i < KMALLOC_SIZES_COUNT; i++) {
        if (size <= kmalloc_caches[i].object_size) {
            return kmem_cache_alloc(&kmalloc_caches[i]);
        }
    }
    
    // Size is too large for kmalloc slabs (over 2048 bytes). 
    // If it's up to 4096 minus some metadata, we could try, but for now
    // we just fail gracefully, as multi-page kmalloc requires a buddy allocator.
    return NULL;
}

void kfree(void* ptr) {
    if (!ptr) return;
    
    uint64_t addr = (uint64_t)ptr;
    struct slab_header* slab = (struct slab_header*)(addr & ~0xFFF);
    
    if (slab->magic == SLAB_MAGIC) {
        kmem_cache_free(slab->cache, ptr);
    } else {
        // If it's a large allocation, we would free it here.
        // Since we don't support large allocations yet, this is a panic.
        print_serial("KERNEL PANIC: kfree on unknown memory!\n");
        while(1);
    }
}

// Phase 40: Memory Reclamation
// Reclaims completely empty slabs from all caches and returns them to the PMM.
// Returns the number of bytes reclaimed.
uint64_t slab_reclaim(void) {
    uint64_t reclaimed_bytes = 0;
    
    for (int i = 0; i < KMALLOC_SIZES_COUNT; i++) {
        struct kmem_cache* cache = &kmalloc_caches[i];
        
        // Use trylock to avoid deadlocks if the reclaimer was called
        // from within a PMM allocation that already holds this lock!
        uint64_t flags = spinlock_irq_save();
        if (!spinlock_try_acquire(&cache->lock)) {
            spinlock_irq_restore(flags);
            continue;
        }
        
        struct slab_header* slab = cache->slabs_free;
        cache->slabs_free = NULL; // Take them all
        
        spinlock_release_irqrestore(&cache->lock, flags);
        
        // Free them to PMM
        while (slab) {
            struct slab_header* next = slab->next;
            // Get physical address by subtracting HHDM offset
            void* phys = (void*)((uint64_t)slab - hhdm_offset);
            pmm_free(phys);
            reclaimed_bytes += 4096;
            slab = next;
        }
    }
    
    return reclaimed_bytes;
}
