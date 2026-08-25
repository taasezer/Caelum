#pragma once

#include <stdint.h>
#include <stdbool.h>

/**
 * Atomics wrap the GCC/Clang __atomic builtins to ensure correct memory ordering
 * and to prevent the compiler from reordering operations around synchronization points.
 */

static inline void atomic_store_u32(volatile uint32_t* ptr, uint32_t val) {
    __atomic_store_n(ptr, val, __ATOMIC_RELEASE);
}

static inline uint32_t atomic_load_u32(volatile uint32_t* ptr) {
    return __atomic_load_n(ptr, __ATOMIC_ACQUIRE);
}

static inline uint32_t atomic_fetch_add_u32(volatile uint32_t* ptr, uint32_t val) {
    return __atomic_fetch_add(ptr, val, __ATOMIC_ACQ_REL);
}

static inline uint32_t atomic_fetch_sub_u32(volatile uint32_t* ptr, uint32_t val) {
    return __atomic_fetch_sub(ptr, val, __ATOMIC_ACQ_REL);
}

static inline bool atomic_compare_exchange_u32(volatile uint32_t* ptr, uint32_t* expected, uint32_t desired) {
    return __atomic_compare_exchange_n(ptr, expected, desired, false, __ATOMIC_ACQ_REL, __ATOMIC_ACQUIRE);
}

// Memory barriers
static inline void memory_barrier_acquire(void) {
    __atomic_thread_fence(__ATOMIC_ACQUIRE);
}

static inline void memory_barrier_release(void) {
    __atomic_thread_fence(__ATOMIC_RELEASE);
}

static inline void memory_barrier_full(void) {
    __atomic_thread_fence(__ATOMIC_SEQ_CST);
}

static inline void cpu_relax(void) {
    __asm__ volatile("pause" ::: "memory");
}
