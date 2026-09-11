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
#define HANDLE_RIGHT_MAP        (1 << 6)

#define HANDLE_RIGHT_ALL        0xFFFFFFFF

#define HANDLE_INVALID          0

#include "sync/spinlock.h"

#define MAX_HANDLES 1024

struct handle_entry {
    struct kobject* obj;
    uint32_t rights;
    uint16_t generation;
    bool valid;
};

struct handle_table {
    struct handle_entry entries[MAX_HANDLES];
    spinlock_t lock;
    bool is_dead;
};

void handle_table_init(struct handle_table* table);
handle_t handle_create(struct handle_table* table, struct kobject* obj, uint32_t rights);
handle_t handle_duplicate(struct handle_table* table, handle_t source_handle, uint32_t restricted_rights);
struct kobject* handle_lookup(struct handle_table* table, handle_t handle, uint32_t required_rights);
bool handle_close(struct handle_table* table, handle_t handle);

#endif // KERNEL_HANDLE_H
