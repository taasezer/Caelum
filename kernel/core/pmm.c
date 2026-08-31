#include "../include/pmm.h"
#include "../include/sync/spinlock.h"
#include "../../limine/limine.h"

extern volatile struct limine_memmap_request memmap_request;
extern uint64_t hhdm_offset;
extern void* early_alloc_pages(size_t count);
extern uint64_t early_mem_get_alloc_next(void);
extern void print_serial(const char* str);

static spinlock_t pmm_lock = SPINLOCK_INIT;
static uint64_t* pmm_bitmap = NULL;
static uint64_t pmm_bitmap_size_bytes = 0;
static uint64_t pmm_max_frames = 0;
static uint64_t pmm_free_frames = 0;
static uint64_t pmm_last_scanned = 0;

static inline void bitmap_set(uint64_t bit) {
    pmm_bitmap[bit / 64] |= (1ULL << (bit % 64));
}

static inline void bitmap_clear(uint64_t bit) {
    pmm_bitmap[bit / 64] &= ~(1ULL << (bit % 64));
}

static inline int bitmap_test(uint64_t bit) {
    return (pmm_bitmap[bit / 64] & (1ULL << (bit % 64))) != 0;
}

void pmm_init(void) {
    if (memmap_request.response == NULL) {
        print_serial("PMM: NO MEMMAP RESPONSE\n");
        __asm__ volatile("cli; hlt");
    }
    
    struct limine_memmap_entry** entries = memmap_request.response->entries;
    uint64_t entry_count = memmap_request.response->entry_count;
    
    // Find highest physical address
    uint64_t highest_addr = 0;
    for (uint64_t i = 0; i < entry_count; i++) {
        uint64_t top = entries[i]->base + entries[i]->length;
        if (top > highest_addr) {
            highest_addr = top;
        }
    }
    
    pmm_max_frames = highest_addr / 4096;
    pmm_bitmap_size_bytes = (pmm_max_frames + 7) / 8;
    // Align to 8 bytes
    pmm_bitmap_size_bytes = (pmm_bitmap_size_bytes + 7) & ~7ULL; 
    
    uint64_t bitmap_pages = (pmm_bitmap_size_bytes + 4095) / 4096;
    
    // Allocate contiguous pages for the bitmap
    void* bitmap_phys = early_alloc_pages(bitmap_pages);
    if (bitmap_phys == (void*)-1 || bitmap_phys == NULL) {
        print_serial("PMM: FAILED TO ALLOCATE BITMAP\n");
        __asm__ volatile("cli; hlt");
    }
    
    pmm_bitmap = (uint64_t*)(hhdm_offset + (uint64_t)bitmap_phys);
    
    // Initialize bitmap: ALL memory is USED by default (value 1)
    for (uint64_t i = 0; i < (pmm_bitmap_size_bytes / 8); i++) {
        pmm_bitmap[i] = 0xFFFFFFFFFFFFFFFFULL;
    }
    
    // Get the boundary of memory already consumed by early allocator
    uint64_t early_allocated_max = early_mem_get_alloc_next();
    
    // Now explicitly FREE (clear to 0) only USABLE frames that haven't been consumed yet
    pmm_free_frames = 0;
    for (uint64_t i = 0; i < entry_count; i++) {
        if (entries[i]->type == LIMINE_MEMMAP_USABLE) {
            uint64_t base = entries[i]->base;
            uint64_t length = entries[i]->length;
            
            // Align base up to 4K
            uint64_t aligned_base = (base + 4095) & ~4095ULL;
            // Align length down after shifting base
            if (aligned_base > base) {
                uint64_t diff = aligned_base - base;
                if (length < diff) continue;
                length -= diff;
            }
            uint64_t aligned_length = length & ~4095ULL;
            uint64_t top = aligned_base + aligned_length;
            
            for (uint64_t addr = aligned_base; addr < top; addr += 4096) {
                // Address 0 is permanently reserved per ADR-0008
                if (addr == 0) continue;
                
                // Do not free frames already given out by early allocator
                if (addr < early_allocated_max) continue;
                
                uint64_t frame_idx = addr / 4096;
                bitmap_clear(frame_idx);
                pmm_free_frames++;
            }
        }
    }
    
    print_serial("CAELUM PMM INIT SUCCESS\n");
}

void* pmm_alloc(void) {
    uint64_t flags = spinlock_irq_save();
    spinlock_acquire(&pmm_lock);
    
    uint64_t allocated_frame = (uint64_t)-1;
    
    // Fast scan logic
    // We scan from pmm_last_scanned to pmm_max_frames
    for (uint64_t i = pmm_last_scanned; i < pmm_max_frames; i++) {
        if (!bitmap_test(i)) {
            bitmap_set(i);
            pmm_last_scanned = i + 1;
            pmm_free_frames--;
            allocated_frame = i;
            break;
        }
    }
    
    // If we hit the top without finding a frame, wrap around and search from 0
    if (allocated_frame == (uint64_t)-1) {
        for (uint64_t i = 0; i < pmm_last_scanned; i++) {
            if (!bitmap_test(i)) {
                bitmap_set(i);
                pmm_last_scanned = i + 1;
                pmm_free_frames--;
                allocated_frame = i;
                break;
            }
        }
    }
    
    if (allocated_frame == (uint64_t)-1) {
        // Phase 40: Direct Synchronous Reclaim
        spinlock_release(&pmm_lock);
        spinlock_irq_restore(flags);
        
        extern uint64_t slab_reclaim(void);
        uint64_t reclaimed = slab_reclaim();
        if (reclaimed > 0) {
            // Recursively try again (safe because we freed something)
            return pmm_alloc();
        }
        
        // If slab_reclaim failed, invoke the OOM Killer
        extern void process_oom_kill_largest(void);
        process_oom_kill_largest();
        
        // Try one last time. OOM killer is synchronous and should have freed pages.
        flags = spinlock_irq_save();
        spinlock_acquire(&pmm_lock);
        
        for (uint64_t i = 0; i < pmm_max_frames; i++) {
            if (!bitmap_test(i)) {
                bitmap_set(i);
                pmm_last_scanned = i + 1;
                pmm_free_frames--;
                allocated_frame = i;
                break;
            }
        }
        
        spinlock_release(&pmm_lock);
        spinlock_irq_restore(flags);
        
        if (allocated_frame == (uint64_t)-1) {
            print_serial("KERNEL PANIC: OUT OF MEMORY AND OOM KILLER FAILED!\n");
            while (1) { __asm__ volatile("cli; hlt"); }
        }
    } else {
        spinlock_release(&pmm_lock);
        spinlock_irq_restore(flags);
    }
    
    void* phys_ptr = (void*)(allocated_frame * 4096);
    
    // Zero initialize the page for security and determinism
    uint8_t* virt = (uint8_t*)((uint64_t)phys_ptr + hhdm_offset);
    for (int i = 0; i < 4096; i++) {
        virt[i] = 0;
    }
    
    return phys_ptr;
}

void* pmm_alloc_node(uint32_t node_id) {
    // Phase 34: NUMA architecture fallback.
    // As we only have Node 0 and a single PMM bitmap (UMA),
    // we fallback to global allocation regardless of node_id.
    // In future phases, this will check the specific node's freelist.
    (void)node_id;
    return pmm_alloc();
}

void pmm_free(void* phys_addr) {
    uint64_t addr = (uint64_t)phys_addr;
    
    // Address 0x0 is permanently reserved and indicates failure. Safe no-op.
    if (addr == 0) return;
    
    // Ensure the physical address is 4KB aligned
    if (addr % 4096 != 0) {
        print_serial("PMM: ATTEMPT TO FREE UNALIGNED ADDRESS\n");
        return;
    }
    
    uint64_t frame_idx = addr / 4096;
    
    if (frame_idx >= pmm_max_frames) {
        print_serial("PMM: ATTEMPT TO FREE OUT OF BOUNDS ADDRESS\n");
        return;
    }
    
    uint64_t flags = spinlock_irq_save();
    spinlock_acquire(&pmm_lock);
    
    if (!bitmap_test(frame_idx)) {
        print_serial("PMM: DOUBLE FREE DETECTED\n");
        // We log it but idempotently proceed to avoid kernel panic for now
    } else {
        bitmap_clear(frame_idx);
        pmm_free_frames++;
        
        // Caching heuristic: if we free a frame lower than our scan index, move the scan index down
        if (frame_idx < pmm_last_scanned) {
            pmm_last_scanned = frame_idx;
        }
    }
    
    spinlock_release(&pmm_lock);
    spinlock_irq_restore(flags);
}
