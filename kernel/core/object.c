#include "../include/object.h"

/*
 * Phase 20 implementation of Kernel Object Model lifecycle.
 */
void kobject_init(struct kobject* obj, kobject_type_t type, void (*destroy_func)(struct kobject*)) {
    if (!obj) {
        return;
    }
    
    obj->type = type;
    obj->destroy = destroy_func;
    __atomic_store_n(&obj->refcount, 1, __ATOMIC_RELEASE);
}

void kobject_retain(struct kobject* obj) {
    if (!obj) return;
    /*
     * We already own a reference, so the object cannot be destroyed concurrently.
     * RELAXED memory ordering is sufficient for simple increment.
     */
    __atomic_fetch_add(&obj->refcount, 1, __ATOMIC_RELAXED);
}

bool kobject_try_retain(struct kobject* obj) {
    if (!obj) return false;

    uint32_t current = __atomic_load_n(&obj->refcount, __ATOMIC_RELAXED);
    
    while (current > 0) {
        /*
         * Attempt to increment if > 0.
         * If the compare-and-swap fails, 'current' is automatically updated to the latest value.
         */
        if (__atomic_compare_exchange_n(&obj->refcount, &current, current + 1, false, __ATOMIC_RELAXED, __ATOMIC_RELAXED)) {
            return true;
        }
    }
    
    /* Reached 0, object is being destroyed, resurrection denied. */
    return false;
}

void kobject_release(struct kobject* obj) {
    if (!obj) return;
    
    /*
     * RELEASE ordering ensures that all memory modifications to the object 
     * by this thread are globally visible before the refcount drops.
     * __atomic_sub_fetch returns the new value after subtraction.
     */
    uint32_t new_count = __atomic_sub_fetch(&obj->refcount, 1, __ATOMIC_RELEASE);
    
    if (new_count == 0) {
        /*
         * This thread made the 1 -> 0 transition. 
         * ACQUIRE fence guarantees we see all prior modifications made by other 
         * threads that previously released this object.
         */
        __atomic_thread_fence(__ATOMIC_ACQUIRE);
        
        if (obj->destroy) {
            obj->destroy(obj);
        }
    }
}
