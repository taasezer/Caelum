#pragma once

#include <stdint.h>
#include "atomic.h"
#include "spinlock.h"

// Writer-preferring Reader/Writer Spinlock
typedef struct {
    volatile uint32_t write_requests;
    volatile uint32_t lock; // 0 = unlocked, 0xFFFFFFFF = write locked, >0 = readers
} rwlock_t;

#define RWLOCK_INIT {0, 0}

static inline void rwlock_init(rwlock_t* rw) {
    atomic_store_u32(&rw->write_requests, 0);
    atomic_store_u32(&rw->lock, 0);
}

static inline void rwlock_read_acquire(rwlock_t* rw) {
    while (1) {
        // Yield to waiting writers to prevent writer starvation
        if (atomic_load_u32(&rw->write_requests) > 0) {
            cpu_relax();
            continue;
        }

        uint32_t val = atomic_load_u32(&rw->lock);
        if (val != 0xFFFFFFFF) { // If not write-locked
            if (atomic_compare_exchange_u32(&rw->lock, &val, val + 1)) {
                break; // Successfully acquired read lock
            }
        }
        cpu_relax();
    }
}

static inline void rwlock_read_release(rwlock_t* rw) {
    atomic_fetch_sub_u32(&rw->lock, 1);
}

static inline void rwlock_write_acquire(rwlock_t* rw) {
    // Announce intention to write, blocking new readers
    atomic_fetch_add_u32(&rw->write_requests, 1);

    while (1) {
        uint32_t val = 0;
        if (atomic_compare_exchange_u32(&rw->lock, &val, 0xFFFFFFFF)) {
            break; // Successfully acquired write lock
        }
        cpu_relax();
    }

    // Retract intention since we now hold the lock
    atomic_fetch_sub_u32(&rw->write_requests, 1);
}

static inline void rwlock_write_release(rwlock_t* rw) {
    // Release the write lock by setting it back to 0
    atomic_store_u32(&rw->lock, 0);
}

// Interrupt-safe variants for rwlock

static inline uint64_t rwlock_read_acquire_irqsave(rwlock_t* rw) {
    uint64_t flags = spinlock_irq_save(); // From spinlock.h, reuse the asm
    rwlock_read_acquire(rw);
    return flags;
}

static inline void rwlock_read_release_irqrestore(rwlock_t* rw, uint64_t flags) {
    rwlock_read_release(rw);
    spinlock_irq_restore(flags);
}

static inline uint64_t rwlock_write_acquire_irqsave(rwlock_t* rw) {
    uint64_t flags = spinlock_irq_save();
    rwlock_write_acquire(rw);
    return flags;
}

static inline void rwlock_write_release_irqrestore(rwlock_t* rw, uint64_t flags) {
    rwlock_write_release(rw);
    spinlock_irq_restore(flags);
}
