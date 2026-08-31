#pragma once

#include <stdint.h>
#include "atomic.h"

// Ticket-based spinlock providing fair, starvation-free FIFO acquisition.
typedef struct {
    volatile uint32_t ticket;
    volatile uint32_t serving;
} spinlock_t;

#define SPINLOCK_INIT {0, 0}

static inline void spinlock_init(spinlock_t* lock) {
    atomic_store_u32(&lock->ticket, 0);
    atomic_store_u32(&lock->serving, 0);
}

static inline void spinlock_acquire(spinlock_t* lock) {
    uint32_t my_ticket = atomic_fetch_add_u32(&lock->ticket, 1);
    while (atomic_load_u32(&lock->serving) != my_ticket) {
        cpu_relax();
    }
}

static inline bool spinlock_try_acquire(spinlock_t* lock) {
    uint32_t current_serving = atomic_load_u32(&lock->serving);
    uint32_t current_ticket = atomic_load_u32(&lock->ticket);
    if (current_ticket == current_serving) {
        if (__atomic_compare_exchange_n(&lock->ticket, &current_ticket, current_ticket + 1, false, __ATOMIC_SEQ_CST, __ATOMIC_SEQ_CST)) {
            return true;
        }
    }
    return false;
}

static inline void spinlock_release(spinlock_t* lock) {
    // Increment the serving counter to hand off to the next in line.
    atomic_fetch_add_u32(&lock->serving, 1);
}

// Interrupt-safe spinlock operations

static inline uint64_t spinlock_irq_save(void) {
    uint64_t flags;
    __asm__ volatile(
        "pushfq\n"
        "popq %0\n"
        "cli\n"
        : "=r" (flags)
        :: "memory"
    );
    return flags;
}

static inline void spinlock_irq_restore(uint64_t flags) {
    __asm__ volatile(
        "pushq %0\n"
        "popfq\n"
        :: "r" (flags)
        : "memory", "cc"
    );
}

static inline uint64_t spinlock_acquire_irqsave(spinlock_t* lock) {
    uint64_t flags = spinlock_irq_save();
    spinlock_acquire(lock);
    return flags;
}

static inline void spinlock_release_irqrestore(spinlock_t* lock, uint64_t flags) {
    spinlock_release(lock);
    spinlock_irq_restore(flags);
}
