#ifndef VMM_H
#define VMM_H

#include <stdint.h>
#include <stdbool.h>

// ---------------------------------------------------------
// Virtual Address Space Layout (4-Level Paging, 48-bit)
// ---------------------------------------------------------

// User Space: 0x0000000000000000 to 0x00007FFFFFFFFFFF
#define VM_USER_SPACE_START  0x0000000000000000ULL
#define VM_USER_SPACE_END    0x00007FFFFFFFFFFFULL

// Canonical Hole (strictly invalid): 0x0000800000000000 to 0xFFFF7FFFFFFFFFFF
#define VM_CANONICAL_HOLE_START 0x0000800000000000ULL
#define VM_CANONICAL_HOLE_END   0xFFFF7FFFFFFFFFFFULL

// Kernel Space: 0xFFFF800000000000 to 0xFFFFFFFFFFFFFFFF
#define VM_KERNEL_SPACE_START 0xFFFF800000000000ULL
#define VM_KERNEL_SPACE_END   0xFFFFFFFFFFFFFFFFULL

// ---------------------------------------------------------
// Mapping Permissions (Architecture Independent Constants)
// ---------------------------------------------------------

#define VM_PROT_NONE    0
#define VM_PROT_READ    (1 << 0)
#define VM_PROT_WRITE   (1 << 1)
#define VM_PROT_EXECUTE (1 << 2)
#define VM_PROT_USER    (1 << 3)

// ---------------------------------------------------------
// Validation Macros
// ---------------------------------------------------------

static inline bool is_user_address(uint64_t addr) {
    return (addr >= VM_USER_SPACE_START && addr <= VM_USER_SPACE_END);
}

static inline bool is_kernel_address(uint64_t addr) {
    return (addr >= VM_KERNEL_SPACE_START && addr <= VM_KERNEL_SPACE_END);
}

static inline bool is_canonical_address(uint64_t addr) {
    return is_user_address(addr) || is_kernel_address(addr);
}

static inline bool is_user_range_valid(uint64_t start, uint64_t size) {
    if (size == 0) return true;
    uint64_t end = start + size - 1;
    // Check overflow
    if (end < start) return false;
    return is_user_address(start) && is_user_address(end);
}

#include "object.h"
#include "sync/spinlock.h"

// ---------------------------------------------------------
// Virtual Memory Objects (VMO)
// ---------------------------------------------------------

typedef enum {
    VMO_TYPE_ANON,
    VMO_TYPE_PHYSICAL
} vmo_type_t;

typedef struct vmo {
    struct kobject kobj; // Base object for refcounting

    vmo_type_t type;
    uint64_t size;       // Must be page-aligned
    
    spinlock_t lock;

    // For ANON VMOs in Phase 37, we will eagerly allocate an array of physical frames
    // In Phase 38 this would become a radix tree or hash table for sparse demand paging.
    uint64_t* frames;    
    uint64_t num_frames;

    struct vmo* parent;  // For COW
    
    // For PHYSICAL VMOs
    uint64_t base_phys;
} vmo_t;

// ---------------------------------------------------------
// Virtual Memory Areas (VMA)
// ---------------------------------------------------------

typedef struct vma {
    uint64_t vaddr;
    uint64_t size;       // Page-aligned
    uint32_t prot;       // VM_PROT_* flags
    
    vmo_t* vmo;          // Backing object
    uint64_t vmo_offset; // Offset into the VMO

    struct vma* next;    // Next VMA in the space (linked list for now)
} vma_t;

// ---------------------------------------------------------
// Virtual Memory Space (vm_space_t)
// ---------------------------------------------------------

typedef struct vm_space {
    uint64_t pml4_phys;  // Hardware page directory
    spinlock_t lock;
    vma_t* vma_list;     // Head of VMA list
    uint64_t rss_frames; // Phase 40: Track mapped physical pages for OOM
} vm_space_t;

// ---------------------------------------------------------
// Core VMM API
// ---------------------------------------------------------

void vmm_init(void);

// VM Space API
vm_space_t* vmm_create_space(void);
void vmm_destroy_space(vm_space_t* space);

// VMO API
vmo_t* vmo_create_anon(uint64_t size);
vmo_t* vmo_create_physical(uint64_t base_phys, uint64_t size);
void vmo_destroy(vmo_t* vmo); // Called automatically when refcount drops to 0

vmo_t* vmo_clone(vmo_t* parent);

// Map/Unmap/Protect/Remap API
uint64_t vmm_find_free_region(vm_space_t* space, uint64_t size);
int vmm_map(vm_space_t* space, uint64_t vaddr, uint64_t size, uint32_t prot, vmo_t* vmo, uint64_t vmo_offset);
int vmm_unmap(vm_space_t* space, uint64_t vaddr, uint64_t size);
int vmm_protect(vm_space_t* space, uint64_t vaddr, uint64_t size, uint32_t prot);
int vmm_remap(vm_space_t* space, uint64_t old_vaddr, uint64_t old_size, uint64_t new_vaddr, uint64_t new_size);

// Phase 38 Page Fault Handler
int page_fault_handler(uint64_t cr2, uint64_t error_code);

#endif // VMM_H
