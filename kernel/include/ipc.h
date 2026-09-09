#ifndef IPC_H
#define IPC_H

#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>
#include "object.h"
#include "handle.h"
#include "sync/spinlock.h"
#include "error.h"

#define MAX_IPC_MSG_SIZE 4096
#define MAX_IPC_HANDLES  16
#define MAX_IPC_QUEUE_DEPTH 64
#define MAX_IPC_QUEUE_BYTES (64 * 1024)

struct ipc_message {
    struct ipc_message* next;
    
    uint32_t payload_size;
    uint32_t num_handles;
    
    // The actual kobjects being transferred.
    // The kernel retains a reference to each object while it's in the queue.
    struct kobject* handles[MAX_IPC_HANDLES];
    
    // Variable length payload follows
    uint8_t payload[];
};

struct ipc_queue {
    struct ipc_message* head;
    struct ipc_message* tail;
    uint32_t count;
    uint32_t bytes;
};

// The shared channel core.
struct ipc_channel {
    spinlock_t lock;
    
    // endpoint_open[0] corresponds to endpoint 0.
    bool endpoint_open[2];
    
    // queues[0] is the queue FOR endpoint 0 (written by endpoint 1)
    // queues[1] is the queue FOR endpoint 1 (written by endpoint 0)
    struct ipc_queue queues[2];
};

struct ipc_endpoint {
    struct kobject kobj; // Base class
    struct ipc_channel* channel;
    uint32_t index; // 0 or 1
};

// System Calls
err_t sys_ipc_create(handle_t* out0, handle_t* out1);
err_t sys_ipc_send(handle_t ep_handle, const void* buffer, uint32_t size, const handle_t* handles, uint32_t num_handles);
err_t sys_ipc_recv(handle_t ep_handle, void* buffer, uint32_t* size_out, handle_t* handles, uint32_t* num_handles_out);

// Initialization
void ipc_init(void);

#endif // IPC_H
