#ifndef KERNEL_PROCESS_H
#define KERNEL_PROCESS_H

#include <stdint.h>
#include "object.h"
#include "handle.h"
#include "sync/spinlock.h"
#include "error.h"

typedef enum {
    PROCESS_STATE_CREATED,
    PROCESS_STATE_RUNNING,
    PROCESS_STATE_ZOMBIE,
    PROCESS_STATE_DEAD
} process_state_t;

typedef struct process {
    struct kobject kobj; // Base object, must be first
    
    uint64_t pid;
    uint64_t pml4_phys; // Physical address of page directory (address space)
    struct vm_space* space; // Pointer to the VMM space abstraction

    spinlock_t lock; // Protects state and parent pointer
    process_state_t state;
    
    struct process* parent; // Holds a kobject reference to the parent

    // Process owns a handle table
    struct handle_table handles;
} process_t;

/*
 * Initialize the process subsystem (PID allocator, etc).
 */
void process_subsystem_init(void);

/*
 * Create a new process.
 * If parent is non-NULL, a reference to parent is held.
 * Returns the new process (with refcount = 1), or NULL on failure.
 */
process_t* process_create(process_t* parent);

/*
 * Lookup a process by its PID.
 * Returns the process WITH its refcount incremented, or NULL if not found.
 * Caller must kobject_release() it.
 */
process_t* process_lookup_by_pid(uint64_t pid);

/*
 * Terminates the process, destroying its handle table and dropping its parent reference.
 */
void process_exit(process_t* proc);

/*
 * Returns the PID of the process.
 */
uint64_t process_get_pid(process_t* proc);

#endif // KERNEL_PROCESS_H
