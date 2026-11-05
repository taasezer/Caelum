#include "../include/vmm.h"
#include "../include/pmm.h"
#include "../include/slab.h"
#include "../include/paging.h"
#include "../include/tlb.h"

extern uint64_t hhdm_offset;

// Caches for VMM structures
static struct kmem_cache* vmo_cache;
static struct kmem_cache* vma_cache;
static struct kmem_cache* vm_space_cache;

static void vmo_destroy_internal(struct kobject* obj) {
    vmo_t* vmo = (vmo_t*)obj;
    if (vmo->type == VMO_TYPE_ANON && vmo->frames) {
        for (uint64_t i = 0; i < vmo->num_frames; i++) {
            if (vmo->frames[i]) {
                pmm_free((void*)vmo->frames[i]);
            }
        }
        uint64_t array_size = vmo->num_frames * sizeof(uint64_t);
        uint64_t array_pages = (array_size + 4095) / 4096;
        for (uint64_t i = 0; i < array_pages; i++) {
            uint64_t frame_phys = ((uint64_t)vmo->frames - hhdm_offset) + (i * 4096);
            pmm_free((void*)frame_phys);
        }
    }
    if (vmo->parent) {
        kobject_release(&vmo->parent->kobj);
    }
    kmem_cache_free(vmo_cache, vmo);
}

void vmm_init(void) {
    vmo_cache = kmem_cache_create("vmo_cache", sizeof(vmo_t), 8);
    vma_cache = kmem_cache_create("vma_cache", sizeof(vma_t), 8);
    vm_space_cache = kmem_cache_create("vm_space_cache", sizeof(vm_space_t), 8);
}

vmo_t* vmo_create_anon(uint64_t size) {
    if (size == 0 || (size % 4096) != 0) return NULL;
    vmo_t* vmo = kmem_cache_alloc(vmo_cache);
    if (!vmo) return NULL;
    
    kobject_init(&vmo->kobj, KOBJECT_VM, vmo_destroy_internal);
    vmo->type = VMO_TYPE_ANON;
    vmo->size = size;
    vmo->parent = NULL;
    spinlock_init(&vmo->lock);
    
    vmo->num_frames = size / 4096;
    uint64_t array_size = vmo->num_frames * sizeof(uint64_t);
    uint64_t array_pages = (array_size + 4095) / 4096;
    
    uint64_t first_frame = 0;
    for (uint64_t i = 0; i < array_pages; i++) {
        uint64_t phys = (uint64_t)pmm_alloc();
        if (!phys) {
            kmem_cache_free(vmo_cache, vmo);
            return NULL;
        }
        if (i == 0) first_frame = phys;
    }
    
    vmo->frames = (uint64_t*)(first_frame + hhdm_offset);
    
    for (uint64_t i = 0; i < vmo->num_frames; i++) {
        vmo->frames[i] = 0; // Phase 38: Lazy allocation
    }
    
    return vmo;
}

vmo_t* vmo_clone(vmo_t* parent) {
    if (!parent || parent->type != VMO_TYPE_ANON) return NULL;
    vmo_t* vmo = kmem_cache_alloc(vmo_cache);
    if (!vmo) return NULL;
    
    kobject_init(&vmo->kobj, KOBJECT_VM, vmo_destroy_internal);
    vmo->type = VMO_TYPE_ANON;
    vmo->size = parent->size;
    spinlock_init(&vmo->lock);
    
    vmo->num_frames = parent->num_frames;
    uint64_t array_size = vmo->num_frames * sizeof(uint64_t);
    uint64_t array_pages = (array_size + 4095) / 4096;
    
    uint64_t first_frame = 0;
    for (uint64_t i = 0; i < array_pages; i++) {
        uint64_t phys = (uint64_t)pmm_alloc();
        if (!phys) {
            kmem_cache_free(vmo_cache, vmo);
            return NULL;
        }
        if (i == 0) first_frame = phys;
    }
    
    vmo->frames = (uint64_t*)(first_frame + hhdm_offset);
    for (uint64_t i = 0; i < vmo->num_frames; i++) {
        vmo->frames[i] = 0; // 0 indicates it should fall back to parent
    }
    
    kobject_retain(&parent->kobj);
    vmo->parent = parent;
    
    return vmo;
}

vmo_t* vmo_create_physical(uint64_t base_phys, uint64_t size) {
    if (size == 0 || (size % 4096) != 0 || (base_phys % 4096) != 0) return NULL;
    vmo_t* vmo = kmem_cache_alloc(vmo_cache);
    if (!vmo) return NULL;
    
    kobject_init(&vmo->kobj, KOBJECT_VM, vmo_destroy_internal);
    vmo->type = VMO_TYPE_PHYSICAL;
    vmo->size = size;
    vmo->base_phys = base_phys;
    vmo->frames = NULL;
    vmo->num_frames = 0;
    vmo->parent = NULL;
    spinlock_init(&vmo->lock);
    
    return vmo;
}

void vmo_destroy(vmo_t* vmo) {
    kobject_release(&vmo->kobj);
}

vm_space_t* vmm_create_space(void) {
    vm_space_t* space = kmem_cache_alloc(vm_space_cache);
    if (!space) return NULL;
    
    space->pml4_phys = paging_create_pml4();
    if (!space->pml4_phys) {
        kmem_cache_free(vm_space_cache, space);
        return NULL;
    }
    
    spinlock_init(&space->lock);
    space->vma_list = NULL;
    space->rss_frames = 0; // Phase 40
    return space;
}

void vmm_destroy_space(vm_space_t* space) {
    if (!space) return;

    // Step 1: Unmap all PTEs (prevent new TLB entries)
    vma_t* current = space->vma_list;
    while (current) {
        for (uint64_t v = current->vaddr; v < current->vaddr + current->size; v += 4096) {
            if (paging_unmap(space->pml4_phys, v) == 0) {
                __atomic_fetch_sub(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
            }
        }
        current = current->next;
    }

    // Step 2: Global TLB shootdown.
    // We MUST do this BEFORE freeing physical frames or page tables,
    // to guarantee no remote CPU has a stale translation mapping to a reused frame.
    tlb_shootdown(space, 0, 0);

    // Step 3: Now it's safe to destroy VMOs (which may free frames to PMM)
    current = space->vma_list;
    while (current) {
        vma_t* next = current->next;
        if (current->vmo) {
            vmo_destroy(current->vmo);
        }
        kmem_cache_free(vma_cache, current);
        current = next;
    }

    // Step 4: Safely free the page tables themselves
    paging_destroy_pml4(space->pml4_phys);

    // Step 5: Free the space object
    kmem_cache_free(vm_space_cache, space);
}

static bool check_overlap(vm_space_t* space, uint64_t vaddr, uint64_t size) {
    uint64_t end = vaddr + size;
    vma_t* curr = space->vma_list;
    while (curr) {
        uint64_t curr_end = curr->vaddr + curr->size;
        if (vaddr < curr_end && end > curr->vaddr) {
            return true;
        }
        curr = curr->next;
    }
    return false;
}

uint64_t vmm_find_free_region(vm_space_t* space, uint64_t size) {
    uint64_t vaddr = 0x100000000; // Start dynamic maps at 4GB
    while (vaddr + size <= VM_USER_SPACE_END) {
        if (!check_overlap(space, vaddr, size)) return vaddr;
        // Find the overlapping VMA to skip past it
        vma_t* curr = space->vma_list;
        uint64_t next_vaddr = vaddr + 4096;
        while (curr) {
            uint64_t curr_end = curr->vaddr + curr->size;
            if (vaddr < curr_end && (vaddr + size) > curr->vaddr) {
                next_vaddr = curr_end;
            }
            curr = curr->next;
        }
        vaddr = next_vaddr;
    }
    return 0;
}

int vmm_map(vm_space_t* space, uint64_t vaddr, uint64_t size, uint32_t prot, vmo_t* vmo, uint64_t vmo_offset) {
    if (!space || !vmo) return -1;
    if (size == 0 || size % 4096 != 0) return -2;
    if (vaddr % 4096 != 0) return -3;
    if (!is_canonical_address(vaddr) || !is_canonical_address(vaddr + size - 1)) return -4;
    
    if ((prot & VM_PROT_WRITE) && (prot & VM_PROT_EXECUTE)) return -5;
    if (vmo_offset + size > vmo->size) return -6;

    spinlock_acquire(&space->lock);
    
    if (check_overlap(space, vaddr, size)) {
        spinlock_release(&space->lock);
        return -7;
    }

    vma_t* vma = kmem_cache_alloc(vma_cache);
    if (!vma) {
        spinlock_release(&space->lock);
        return -8;
    }

    vma->vaddr = vaddr;
    vma->size = size;
    vma->prot = prot;
    vma->vmo = vmo;
    vma->vmo_offset = vmo_offset;
    
    kobject_retain(&vmo->kobj);

    vma->next = space->vma_list;
    space->vma_list = vma;
    
    if (prot != VM_PROT_NONE) {
        for (uint64_t offset = 0; offset < size; offset += 4096) {
            uint64_t phys = 0;
            uint32_t eff_prot = prot;
            
            if (vmo->type == VMO_TYPE_PHYSICAL) {
                phys = vmo->base_phys + vmo_offset + offset;
            } else {
                uint64_t frame_idx = (vmo_offset + offset) / 4096;
                phys = vmo->frames[frame_idx];
                if (phys == 0 && vmo->parent) {
                    vmo_t* p = vmo->parent;
                    while (p && p->frames[frame_idx] == 0) p = p->parent;
                    if (p) {
                        phys = p->frames[frame_idx];
                        eff_prot &= ~VM_PROT_WRITE; // Force COW read-only
                    }
                }
            }
            
            if (phys) {
                int res = paging_map(space->pml4_phys, vaddr + offset, phys, eff_prot);
                if (res == 0) {
                    __atomic_fetch_add(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
                } else if (res < 0) {
                    spinlock_release(&space->lock);
                    return -9;
                }
            }
        }
    }

    spinlock_release(&space->lock);
    return 0;
}

int vmm_unmap(vm_space_t* space, uint64_t vaddr, uint64_t size) {
    if (!space) return -1;
    if (size == 0 || size % 4096 != 0) return -2;
    if (vaddr % 4096 != 0) return -3;
    
    spinlock_acquire(&space->lock);
    
    vma_t* prev = NULL;
    vma_t* curr = space->vma_list;
    
    while (curr) {
        if (curr->vaddr == vaddr && curr->size == size) {
            if (prev) prev->next = curr->next;
            else space->vma_list = curr->next;
            
            for (uint64_t v = curr->vaddr; v < curr->vaddr + curr->size; v += 4096) {
                if (paging_unmap(space->pml4_phys, v) == 0) {
                    __atomic_fetch_sub(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
                }
            }
            
            vmo_t* vmo = curr->vmo;
            vma_t* vma = curr;
            uint64_t unmap_vaddr = curr->vaddr;
            size_t unmap_size = curr->size;
            
            spinlock_release(&space->lock);
            tlb_shootdown(space, unmap_vaddr, unmap_size);

            vmo_destroy(vmo);
            kmem_cache_free(vma_cache, vma);
            return 0;
        }
        prev = curr;
        curr = curr->next;
    }
    
    spinlock_release(&space->lock);
    return -4;
}

int vmm_remap(vm_space_t* space, uint64_t old_vaddr, uint64_t old_size, uint64_t new_vaddr, uint64_t new_size) {
    if (!space) return -1;
    if (old_size == 0 || new_size == 0 || old_size % 4096 != 0 || new_size % 4096 != 0) return -2;
    if (old_vaddr % 4096 != 0 || new_vaddr % 4096 != 0) return -3;
    
    spinlock_acquire(&space->lock);
    
    vma_t* curr = space->vma_list;
    vma_t* prev = NULL;
    while (curr) {
        if (curr->vaddr == old_vaddr && curr->size == old_size) break;
        prev = curr;
        curr = curr->next;
    }
    
    if (!curr) {
        spinlock_release(&space->lock);
        return -4;
    }
    
    if (curr->vmo_offset + new_size > curr->vmo->size) {
        spinlock_release(&space->lock);
        return -5;
    }
    
    // Temporarily unlink to avoid self-overlap
    if (prev) prev->next = curr->next;
    else space->vma_list = curr->next;
    
    if (check_overlap(space, new_vaddr, new_size)) {
        // Rollback
        curr->next = space->vma_list;
        space->vma_list = curr;
        spinlock_release(&space->lock);
        return -6;
    }
    
    for (uint64_t v = old_vaddr; v < old_vaddr + old_size; v += 4096) {
        if (paging_unmap(space->pml4_phys, v) == 0) {
            __atomic_fetch_sub(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
        }
    }
    
    curr->vaddr = new_vaddr;
    curr->size = new_size;
    
    if (curr->prot != VM_PROT_NONE) {
        for (uint64_t offset = 0; offset < new_size; offset += 4096) {
            uint64_t phys = 0;
            uint32_t eff_prot = curr->prot;
            
            if (curr->vmo->type == VMO_TYPE_PHYSICAL) {
                phys = curr->vmo->base_phys + curr->vmo_offset + offset;
            } else {
                uint64_t frame_idx = (curr->vmo_offset + offset) / 4096;
                phys = curr->vmo->frames[frame_idx];
                if (phys == 0 && curr->vmo->parent) {
                    vmo_t* p = curr->vmo->parent;
                    while (p && p->frames[frame_idx] == 0) p = p->parent;
                    if (p) {
                        phys = p->frames[frame_idx];
                        eff_prot &= ~VM_PROT_WRITE;
                    }
                }
            }
            
            if (phys) {
                if (paging_map(space->pml4_phys, new_vaddr + offset, phys, eff_prot) == 0) {
                    __atomic_fetch_add(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
                }
            }
        }
    }
    
    curr->next = space->vma_list;
    space->vma_list = curr;
    
    spinlock_release(&space->lock);
    tlb_shootdown(space, old_vaddr, old_size);
    return 0;
}

int vmm_protect(vm_space_t* space, uint64_t vaddr, uint64_t size, uint32_t prot) {
    if (!space) return -1;
    if ((prot & VM_PROT_WRITE) && (prot & VM_PROT_EXECUTE)) return -5;
    
    spinlock_acquire(&space->lock);
    vma_t* curr = space->vma_list;
    while (curr) {
        if (curr->vaddr == vaddr && curr->size == size) {
            curr->prot = prot;
            if (prot != VM_PROT_NONE) {
                for (uint64_t offset = 0; offset < size; offset += 4096) {
                    uint64_t phys = paging_get_phys(space->pml4_phys, vaddr + offset);
                    if (phys) {
                        if (paging_unmap(space->pml4_phys, vaddr + offset) == 0) {
                            __atomic_fetch_sub(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
                        }
                        if (paging_map(space->pml4_phys, vaddr + offset, phys, prot) == 0) {
                            __atomic_fetch_add(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
                        }
                    }
                }
            } else {
                for (uint64_t offset = 0; offset < size; offset += 4096) {
                    if (paging_unmap(space->pml4_phys, vaddr + offset) == 0) {
                        __atomic_fetch_sub(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
                    }
                }
            }
            
            spinlock_release(&space->lock);
            tlb_shootdown(space, vaddr, size);
            return 0;
        }
        curr = curr->next;
    }
    
    spinlock_release(&space->lock);
    return -4;
}

#include "../include/thread.h"
#include "../include/process.h"

extern void kernel_print(const char* str);
extern void print_hex(uint64_t val);

int page_fault_handler(uint64_t cr2, uint64_t error_code) {
    thread_t* current = thread_get_current();
    if (!current || !current->owner) {
        kernel_print("[PF] No current thread or owner!\n");
        return -1;
    }
    
    vm_space_t* space = current->owner->space;
    if (!space) {
        // If there is no active process space, it is an unrecoverable kernel fault
        kernel_print("[PF] Kernel fault without space! cr2=");
        print_hex(cr2);
        kernel_print(" err=");
        print_hex(error_code);
        kernel_print("\n");
        return -1;
    }
    
    uint64_t page_vaddr = cr2 & PAGE_MASK;
    bool is_write = (error_code & 2) != 0;
    bool is_user = (error_code & 4) != 0;
    bool is_instruction_fetch = (error_code & 16) != 0;
    
    // Add debug print for all faults for now
    kernel_print("[PF] Fault at cr2=");
    print_hex(cr2);
    kernel_print(" err=");
    print_hex(error_code);
    kernel_print(" write=");
    print_hex(is_write);
    kernel_print(" user=");
    print_hex(is_user);
    kernel_print("\n");
    
    spinlock_acquire(&space->lock);
    vma_t* curr = space->vma_list;
    while (curr) {
        if (page_vaddr >= curr->vaddr && page_vaddr < curr->vaddr + curr->size) {
            
            // 1. Guard Page Check
            if (curr->prot == VM_PROT_NONE) {
                spinlock_release(&space->lock);
                kernel_print("[PF] Guard page!\n");
                return -2;
            }
            
            // 2. Protection Checks
            if (is_write && !(curr->prot & VM_PROT_WRITE)) {
                spinlock_release(&space->lock);
                kernel_print("[PF] Write violation!\n");
                return -3;
            }
            if (is_instruction_fetch && !(curr->prot & VM_PROT_EXECUTE)) {
                spinlock_release(&space->lock);
                kernel_print("[PF] Exec violation!\n");
                return -4;
            }
            if (is_user && !(curr->prot & VM_PROT_USER)) {
                spinlock_release(&space->lock);
                kernel_print("[PF] User violation!\n");
                return -7;
            }
            
            uint64_t offset = page_vaddr - curr->vaddr;
            uint64_t frame_idx = (curr->vmo_offset + offset) / 4096;
            
            if (curr->vmo->type == VMO_TYPE_ANON) {
                // If it's a completely unallocated frame (and no parent) or COW resolution needed
                
                spinlock_acquire(&curr->vmo->lock);
                
                uint64_t parent_phys = 0;
                vmo_t* p = curr->vmo->parent;
                while (p && p->frames[frame_idx] == 0) p = p->parent;
                if (p) parent_phys = p->frames[frame_idx];
                
                if (curr->vmo->frames[frame_idx] == 0) {
                    if (is_write || !parent_phys) {
                        // Allocate new frame: Either writing to COW page, or demand paging a brand new frame
                        uint64_t new_frame = (uint64_t)pmm_alloc();
                        if (!new_frame) { 
                            kernel_print("[PF] pmm_alloc failed!\n");
                            spinlock_release(&curr->vmo->lock);
                            spinlock_release(&space->lock); 
                            return -1; 
                        }
                        
                        void* dst = (void*)(new_frame + hhdm_offset);
                        if (parent_phys) {
                            void* src = (void*)(parent_phys + hhdm_offset);
                            for (int i=0; i<4096/8; i++) ((uint64_t*)dst)[i] = ((uint64_t*)src)[i];
                        } else {
                            for (int i=0; i<4096/8; i++) ((uint64_t*)dst)[i] = 0;
                        }
                        
                        curr->vmo->frames[frame_idx] = new_frame;
                        spinlock_release(&curr->vmo->lock);
                        
                        if (paging_unmap(space->pml4_phys, page_vaddr) == 0) {
                            __atomic_fetch_sub(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
                        }
                        if (paging_map(space->pml4_phys, page_vaddr, new_frame, curr->prot) == 0) {
                            __atomic_fetch_add(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
                        }
                        
                        spinlock_release(&space->lock);
                        tlb_shootdown(space, page_vaddr, 4096);
                        return 0;
                    } else {
                        // Read fault, and parent has it: Map parent read-only
                        if (paging_unmap(space->pml4_phys, page_vaddr) == 0) {
                            __atomic_fetch_sub(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
                        }
                        uint32_t eff_prot = curr->prot & ~VM_PROT_WRITE;
                        if (paging_map(space->pml4_phys, page_vaddr, parent_phys, eff_prot) == 0) {
                            __atomic_fetch_add(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
                        }
                        
                        spinlock_release(&space->lock);
                        tlb_shootdown(space, page_vaddr, 4096);
                        return 0;
                    }
                } else {
                    // We have our own frame! But why did we fault? 
                    // Most likely it just wasn't mapped yet because of lazy vmm_map.
                    if (paging_unmap(space->pml4_phys, page_vaddr) == 0) {
                        __atomic_fetch_sub(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
                    }
                    if (paging_map(space->pml4_phys, page_vaddr, curr->vmo->frames[frame_idx], curr->prot) == 0) {
                        __atomic_fetch_add(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
                    }
                    
                    spinlock_release(&space->lock);
                    tlb_shootdown(space, page_vaddr, 4096);
                    return 0;
                }
            } else if (curr->vmo->type == VMO_TYPE_PHYSICAL) {
                // Physical demand paging
                uint64_t phys = curr->vmo->base_phys + curr->vmo_offset + offset;
                if (paging_unmap(space->pml4_phys, page_vaddr) == 0) {
                    __atomic_fetch_sub(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
                }
                if (paging_map(space->pml4_phys, page_vaddr, phys, curr->prot) == 0) {
                    __atomic_fetch_add(&space->rss_frames, 1, __ATOMIC_SEQ_CST);
                }
                
                spinlock_release(&space->lock);
                tlb_shootdown(space, page_vaddr, 4096);
                return 0;
            }
            
            spinlock_release(&space->lock);
            kernel_print("[PF] Unknown VMO type!\n");
            return -5;
        }
        curr = curr->next;
    }
    spinlock_release(&space->lock);
    kernel_print("[PF] Not found in VMA list!\n");
    return -6; // Invalid VMA / Unmapped Address
}
