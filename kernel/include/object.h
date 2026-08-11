#ifndef KERNEL_OBJECT_H
#define KERNEL_OBJECT_H

#include <stdint.h>

/* 
 * handle_t: Opaque identifier used by userspace and other kernel subsystems 
 * to reference a kernel object safely.
 */
typedef uint32_t handle_t;

/*
 * kobject_type: Enumerates the core resource types in Caelum.
 * (Phase 19 definition of kernel resources).
 */
typedef enum {
    KOBJECT_UNKNOWN = 0,
    KOBJECT_PROCESS,
    KOBJECT_THREAD,
    KOBJECT_FILE,
    KOBJECT_DIRECTORY,
    KOBJECT_SOCKET,
    KOBJECT_DEVICE,
    KOBJECT_TIMER,
    KOBJECT_IPC_ENDPOINT,
    KOBJECT_SHARED_MEMORY,
    KOBJECT_VM,
    KOBJECT_CONTAINER
} kobject_type_t;

/*
 * kobject: The base structure for all kernel resources.
 * Only the minimum definition required for Phase 19 is included here.
 * Note: Advanced reference counting and lifecycle management belongs to Phase 20.
 */
#include <stdbool.h>

struct kobject {
    kobject_type_t type;
    uint32_t refcount;
    void (*destroy)(struct kobject*);
};

/*
 * Initializes an object. 
 */
void kobject_init(struct kobject* obj, kobject_type_t type, void (*destroy_func)(struct kobject*));

/*
 * Retains a strong reference to the object.
 * Safe to call ONLY if you already own a reference.
 */
void kobject_retain(struct kobject* obj);

/*
 * Attempts to retain a reference.
 * Returns true if successful, false if the object is already destroying (refcount == 0).
 */
bool kobject_try_retain(struct kobject* obj);

/*
 * Releases a strong reference to the object.
 * If the reference count drops to 0, the object's destroy callback is invoked.
 */
void kobject_release(struct kobject* obj);

#endif // KERNEL_OBJECT_H
