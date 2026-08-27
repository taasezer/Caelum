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

#endif // VMM_H
