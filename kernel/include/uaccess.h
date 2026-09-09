#ifndef UACCESS_H
#define UACCESS_H

#include <stdint.h>
#include <stdbool.h>

extern int validate_user_ptr(const void* ptr, uint64_t size);

// Returns true on success, false on fault or invalid address
static inline bool copy_from_user(void* dest, const void* user_src, uint64_t size) {
    if (size == 0) return true;
    if (!validate_user_ptr(user_src, size)) return false;
    
    int err = 0;
    uint64_t dummy;
    
    __asm__ volatile (
        "lea 1f(%%rip), %0\n"
        "mov %0, %%gs:4136\n"
        "rep movsb\n"
        "movq $0, %%gs:4136\n"
        "jmp 2f\n"
        "1:\n"
        "mov %%eax, %1\n"
        "movq $0, %%gs:4136\n"
        "2:\n"
        : "=&r"(dummy), "+r"(err), "+D"(dest), "+S"(user_src), "+c"(size)
        :
        : "memory"
    );
    
    return err == 0;
}

static inline bool copy_to_user(void* user_dest, const void* src, uint64_t size) {
    if (size == 0) return true;
    if (!validate_user_ptr(user_dest, size)) return false;
    
    int err = 0;
    uint64_t dummy;
    
    __asm__ volatile (
        "lea 1f(%%rip), %0\n"
        "mov %0, %%gs:4136\n"
        "rep movsb\n"
        "movq $0, %%gs:4136\n"
        "jmp 2f\n"
        "1:\n"
        "mov %%eax, %1\n"
        "movq $0, %%gs:4136\n"
        "2:\n"
        : "=&r"(dummy), "+r"(err), "+D"(user_dest), "+S"(src), "+c"(size)
        :
        : "memory"
    );
    
    return err == 0;
}

#endif // UACCESS_H
