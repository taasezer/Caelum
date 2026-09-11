#include "../include/handle.h"
#include <stddef.h>

static handle_t make_handle(uint16_t index, uint16_t generation) {
    return ((uint32_t)generation << 16) | index;
}

static uint16_t get_index(handle_t handle) {
    return handle & 0xFFFF;
}

static uint16_t get_generation(handle_t handle) {
    return (handle >> 16) & 0xFFFF;
}

void handle_table_init(struct handle_table* table) {
    if (!table) return;
    spinlock_init(&table->lock);
    table->is_dead = false;
    for (int i = 0; i < MAX_HANDLES; i++) {
        table->entries[i].obj = NULL;
        table->entries[i].rights = 0;
        table->entries[i].generation = 0;
        table->entries[i].valid = false;
    }
}

handle_t handle_create(struct handle_table* table, struct kobject* obj, uint32_t rights) {
    if (!table || !obj) return HANDLE_INVALID;

    uint64_t flags = spinlock_acquire_irqsave(&table->lock);
    if (table->is_dead) {
        spinlock_release_irqrestore(&table->lock, flags);
        return HANDLE_INVALID;
    }

    for (uint16_t i = 1; i < MAX_HANDLES; i++) { // Skip index 0 (HANDLE_INVALID)
        if (!table->entries[i].valid) {
            table->entries[i].obj = obj;
            table->entries[i].rights = rights;
            table->entries[i].valid = true;
            
            // Advance generation to prevent stale handles from matching
            table->entries[i].generation++;
            if (table->entries[i].generation == 0) {
                table->entries[i].generation = 1; // 0 generation is reserved for unused/invalid
            }

            handle_t h = make_handle(i, table->entries[i].generation);
            
            // Increment the object's refcount safely while we hold the lock
            kobject_retain(obj);
            
            spinlock_release_irqrestore(&table->lock, flags);
            return h;
        }
    }
    spinlock_release_irqrestore(&table->lock, flags);
    return HANDLE_INVALID;
}

handle_t handle_duplicate(struct handle_table* table, handle_t source_handle, uint32_t restricted_rights) {
    if (!table || source_handle == HANDLE_INVALID) return HANDLE_INVALID;

    uint16_t idx = get_index(source_handle);
    uint16_t gen = get_generation(source_handle);

    if (idx == 0 || idx >= MAX_HANDLES) return HANDLE_INVALID;

    uint64_t flags = spinlock_acquire_irqsave(&table->lock);
    if (table->is_dead) {
        spinlock_release_irqrestore(&table->lock, flags);
        return HANDLE_INVALID;
    }

    struct handle_entry* entry = &table->entries[idx];
    
    if (!entry->valid || entry->generation != gen) {
        spinlock_release_irqrestore(&table->lock, flags);
        return HANDLE_INVALID;
    }

    if ((entry->rights & HANDLE_RIGHT_DUPLICATE) == 0) {
        spinlock_release_irqrestore(&table->lock, flags);
        return HANDLE_INVALID;
    }

    // Rights must be a subset
    if ((entry->rights & restricted_rights) != restricted_rights) {
        spinlock_release_irqrestore(&table->lock, flags);
        return HANDLE_INVALID;
    }

    struct kobject* obj = entry->obj;

    // Find a new slot
    for (uint16_t i = 1; i < MAX_HANDLES; i++) {
        if (!table->entries[i].valid) {
            table->entries[i].obj = obj;
            table->entries[i].rights = restricted_rights;
            table->entries[i].valid = true;
            
            table->entries[i].generation++;
            if (table->entries[i].generation == 0) {
                table->entries[i].generation = 1;
            }

            handle_t h = make_handle(i, table->entries[i].generation);
            
            kobject_retain(obj);
            
            spinlock_release_irqrestore(&table->lock, flags);
            return h;
        }
    }

    spinlock_release_irqrestore(&table->lock, flags);
    return HANDLE_INVALID;
}

struct kobject* handle_lookup(struct handle_table* table, handle_t handle, uint32_t required_rights) {
    if (!table || handle == HANDLE_INVALID) return NULL;

    uint16_t idx = get_index(handle);
    uint16_t gen = get_generation(handle);

    if (idx == 0 || idx >= MAX_HANDLES) return NULL;

    uint64_t flags = spinlock_acquire_irqsave(&table->lock);
    struct handle_entry* entry = &table->entries[idx];

    if (!entry->valid || entry->generation != gen) {
        spinlock_release_irqrestore(&table->lock, flags);
        extern void kernel_print(const char* str);
        kernel_print("[TEST] handle_lookup failed: invalid or gen mismatch\n");
        return NULL;
    }

    if ((entry->rights & required_rights) != required_rights) {
        spinlock_release_irqrestore(&table->lock, flags);
        extern void kernel_print(const char* str);
        extern void print_hex(uint64_t val);
        kernel_print("[TEST] handle_lookup failed: rights mismatch. Has: ");
        print_hex(entry->rights);
        kernel_print(" Needs: ");
        print_hex(required_rights);
        kernel_print("\n");
        return NULL;
    }

    struct kobject* obj = entry->obj;
    if (kobject_try_retain(obj)) {
        spinlock_release_irqrestore(&table->lock, flags);
        return obj;
    }

    spinlock_release_irqrestore(&table->lock, flags);
    return NULL;
}

bool handle_close(struct handle_table* table, handle_t handle) {
    if (!table || handle == HANDLE_INVALID) return false;

    uint16_t idx = get_index(handle);
    uint16_t gen = get_generation(handle);

    if (idx == 0 || idx >= MAX_HANDLES) return false;

    uint64_t flags = spinlock_acquire_irqsave(&table->lock);
    struct handle_entry* entry = &table->entries[idx];

    if (!entry->valid || entry->generation != gen) {
        spinlock_release_irqrestore(&table->lock, flags);
        return false;
    }

    if ((entry->rights & HANDLE_RIGHT_CLOSE) == 0) {
        spinlock_release_irqrestore(&table->lock, flags);
        return false;
    }

    struct kobject* obj = entry->obj;
    entry->valid = false;
    entry->obj = NULL;
    // Generation will increment next time slot is used

    spinlock_release_irqrestore(&table->lock, flags);

    kobject_release(obj);
    return true;
}
