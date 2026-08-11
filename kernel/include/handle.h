#ifndef KERNEL_HANDLE_H
#define KERNEL_HANDLE_H

#include "object.h"

/* Handle Rights */
#define HANDLE_RIGHT_READ       (1 << 0)
#define HANDLE_RIGHT_WRITE      (1 << 1)
#define HANDLE_RIGHT_EXECUTE    (1 << 2)
#define HANDLE_RIGHT_DUPLICATE  (1 << 3)
#define HANDLE_RIGHT_TRANSFER   (1 << 4)
#define HANDLE_RIGHT_CLOSE      (1 << 5)

#define HANDLE_RIGHT_ALL        0xFFFFFFFF

#define HANDLE_INVALID          0

/*
 * Create a new handle for a given kobject, granting the specified rights.
 * This function retains the object automatically.
 * Returns HANDLE_INVALID if creation fails (e.g., table full).
 */
handle_t handle_create(struct kobject* obj, uint32_t rights);

/*
 * Duplicate an existing handle.
 * The new handle points to the same object.
 * `restricted_rights` allows reducing rights (must be a subset of the original rights).
 * The original handle must have HANDLE_RIGHT_DUPLICATE.
 * Returns HANDLE_INVALID on failure.
 */
handle_t handle_duplicate(handle_t source_handle, uint32_t restricted_rights);

/*
 * Lookup an object by handle.
 * Verifies that the handle is valid, generation matches, and possesses `required_rights`.
 * If successful, returns the object pointer WITH its reference count incremented.
 * The caller MUST call kobject_release() on the returned object when done.
 * Returns NULL on failure.
 */
struct kobject* handle_lookup(handle_t handle, uint32_t required_rights);

/*
 * Close a handle.
 * The handle must possess HANDLE_RIGHT_CLOSE.
 * This invalidates the handle and releases the underlying kobject's reference.
 * Returns true if successfully closed, false otherwise.
 */
bool handle_close(handle_t handle);

#endif // KERNEL_HANDLE_H
