#include "../include/handle.h"
#include <stddef.h>

#define MAX_HANDLES 1024

struct handle_entry {
    struct kobject* obj;
    uint32_t rights;
    uint16_t generation;
    bool valid;
};

static struct handle_entry handle_table[MAX_HANDLES];
static volatile int handle_table_lock = 0;

static void acquire_lock(void) {
    while (__atomic_test_and_set(&handle_table_lock, __ATOMIC_ACQUIRE)) {
        __builtin_ia32_pause();
    }
}

static void release_lock(void) {
    __atomic_clear(&handle_table_lock, __ATOMIC_RELEASE);
}

static handle_t make_handle(uint16_t index, uint16_t generation) {
    return ((uint32_t)generation << 16) | index;
}

static uint16_t get_index(handle_t handle) {
    return handle & 0xFFFF;
}

static uint16_t get_generation(handle_t handle) {
    return (handle >> 16) & 0xFFFF;
}

handle_t handle_create(struct kobject* obj, uint32_t rights) {
    if (!obj) return HANDLE_INVALID;

    acquire_lock();
    for (uint16_t i = 1; i < MAX_HANDLES; i++) { // Skip index 0 (HANDLE_INVALID)
        if (!handle_table[i].valid) {
            handle_table[i].obj = obj;
            handle_table[i].rights = rights;
            handle_table[i].valid = true;
            
            // Advance generation to prevent stale handles from matching
            handle_table[i].generation++;
            if (handle_table[i].generation == 0) {
                handle_table[i].generation = 1; // 0 generation is reserved for unused/invalid
            }

            handle_t h = make_handle(i, handle_table[i].generation);
            
            // Increment the object's refcount safely while we hold the lock
            kobject_retain(obj);
            
            release_lock();
            return h;
        }
    }
    release_lock();
    return HANDLE_INVALID;
}

handle_t handle_duplicate(handle_t source_handle, uint32_t restricted_rights) {
    if (source_handle == HANDLE_INVALID) return HANDLE_INVALID;

    uint16_t idx = get_index(source_handle);
    uint16_t gen = get_generation(source_handle);

    if (idx == 0 || idx >= MAX_HANDLES) return HANDLE_INVALID;

    acquire_lock();
    struct handle_entry* entry = &handle_table[idx];
    
    if (!entry->valid || entry->generation != gen) {
        release_lock();
        return HANDLE_INVALID;
    }

    if ((entry->rights & HANDLE_RIGHT_DUPLICATE) == 0) {
        release_lock();
        return HANDLE_INVALID;
    }

    // Rights must be a subset
    if ((entry->rights & restricted_rights) != restricted_rights) {
        release_lock();
        return HANDLE_INVALID;
    }

    struct kobject* obj = entry->obj;

    // Find a new slot
    for (uint16_t i = 1; i < MAX_HANDLES; i++) {
        if (!handle_table[i].valid) {
            handle_table[i].obj = obj;
            handle_table[i].rights = restricted_rights;
            handle_table[i].valid = true;
            
            handle_table[i].generation++;
            if (handle_table[i].generation == 0) {
                handle_table[i].generation = 1;
            }

            handle_t new_h = make_handle(i, handle_table[i].generation);
            
            kobject_retain(obj);
            
            release_lock();
            return new_h;
        }
    }
    
    release_lock();
    return HANDLE_INVALID;
}

struct kobject* handle_lookup(handle_t handle, uint32_t required_rights) {
    if (handle == HANDLE_INVALID) return NULL;

    uint16_t idx = get_index(handle);
    uint16_t gen = get_generation(handle);

    if (idx == 0 || idx >= MAX_HANDLES) return NULL;

    acquire_lock();
    struct handle_entry* entry = &handle_table[idx];
    
    if (!entry->valid || entry->generation != gen) {
        release_lock();
        return NULL;
    }

    if ((entry->rights & required_rights) != required_rights) {
        release_lock();
        return NULL;
    }

    struct kobject* obj = entry->obj;
    
    if (kobject_try_retain(obj)) {
        release_lock();
        return obj;
    }
    
    release_lock();
    return NULL;
}

bool handle_close(handle_t handle) {
    if (handle == HANDLE_INVALID) return false;

    uint16_t idx = get_index(handle);
    uint16_t gen = get_generation(handle);

    if (idx == 0 || idx >= MAX_HANDLES) return false;

    acquire_lock();
    struct handle_entry* entry = &handle_table[idx];
    
    if (!entry->valid || entry->generation != gen) {
        release_lock();
        return false;
    }

    if ((entry->rights & HANDLE_RIGHT_CLOSE) == 0) {
        release_lock();
        return false;
    }

    struct kobject* obj = entry->obj;
    
    // Invalidate
    entry->valid = false;
    entry->obj = NULL;
    
    release_lock();

    // Release outside the lock to prevent deadlock if destroy() calls handle functions
    kobject_release(obj);
    
    return true;
}
