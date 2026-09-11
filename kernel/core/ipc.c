#include "../include/ipc.h"
#include "../include/slab.h"
#include "../include/process.h"
#include "../include/thread.h"
#include "../include/syscall.h"
#include "../include/uaccess.h"

// Prototypes
static void ipc_endpoint_destroy(struct kobject* obj);

void ipc_init(void) {
    // Nothing for now, relies on kmalloc.
}

static void free_message(struct ipc_message* msg) {
    for (uint32_t i = 0; i < msg->num_handles; i++) {
        kobject_release(msg->handles[i]);
    }
    kfree(msg);
}

static void ipc_endpoint_destroy(struct kobject* obj) {
    struct ipc_endpoint* ep = (struct ipc_endpoint*)obj;
    struct ipc_channel* chan = ep->channel;
    
    spinlock_acquire(&chan->lock);
    chan->endpoint_open[ep->index] = false;
    
    bool both_closed = (!chan->endpoint_open[0] && !chan->endpoint_open[1]);
    
    if (both_closed) {
        // Drain both queues
        for (int q = 0; q < 2; q++) {
            struct ipc_message* msg = chan->queues[q].head;
            while (msg) {
                struct ipc_message* next = msg->next;
                free_message(msg);
                msg = next;
            }
            chan->queues[q].head = NULL;
            chan->queues[q].tail = NULL;
        }
        spinlock_release(&chan->lock);
        kfree(chan);
    } else {
        spinlock_release(&chan->lock);
    }
    
    kfree(ep);
}

err_t sys_ipc_create(handle_t* out0, handle_t* out1) {
    // We only actually write TO out0, so we just use validate_user_ptr for now or handle faults later.
    // Wait, sys_ipc_create only writes to out0 and out1.
    if (!validate_user_ptr(out0, sizeof(handle_t)) || !validate_user_ptr(out1, sizeof(handle_t))) {
        return ERR_INVALID_ARGS;
    }
    
    struct ipc_channel* chan = kmalloc(sizeof(struct ipc_channel));
    if (!chan) return ERR_NO_MEMORY;
    
    spinlock_init(&chan->lock);
    chan->endpoint_open[0] = true;
    chan->endpoint_open[1] = true;
    
    chan->queues[0].head = chan->queues[0].tail = NULL;
    chan->queues[0].count = chan->queues[0].bytes = 0;
    
    chan->queues[1].head = chan->queues[1].tail = NULL;
    chan->queues[1].count = chan->queues[1].bytes = 0;
    
    struct ipc_endpoint* ep0 = kmalloc(sizeof(struct ipc_endpoint));
    struct ipc_endpoint* ep1 = kmalloc(sizeof(struct ipc_endpoint));
    
    if (!ep0 || !ep1) {
        if (ep0) kfree(ep0);
        if (ep1) kfree(ep1);
        kfree(chan);
        return ERR_NO_MEMORY;
    }
    
    kobject_init(&ep0->kobj, KOBJECT_IPC_ENDPOINT, ipc_endpoint_destroy);
    ep0->channel = chan;
    ep0->index = 0;
    
    kobject_init(&ep1->kobj, KOBJECT_IPC_ENDPOINT, ipc_endpoint_destroy);
    ep1->channel = chan;
    ep1->index = 1;
    
    struct process* p = thread_get_current()->owner;
    
    // Use full rights for new handles
    uint32_t rights = HANDLE_RIGHT_READ | HANDLE_RIGHT_WRITE | HANDLE_RIGHT_TRANSFER | HANDLE_RIGHT_DUPLICATE | HANDLE_RIGHT_CLOSE;
    
    handle_t h0 = handle_create(&p->handles, &ep0->kobj, rights);
    handle_t h1 = handle_create(&p->handles, &ep1->kobj, rights);
    
    if (h0 == HANDLE_INVALID || h1 == HANDLE_INVALID) {
        if (h0 != HANDLE_INVALID) handle_close(&p->handles, h0);
        if (h1 != HANDLE_INVALID) handle_close(&p->handles, h1);
        
        // Manual cleanup if handle_create failed (meaning refcount is still 0)
        // Wait, kobject_init sets refcount to 0. handle_create increments it to 1.
        // If handle_create failed, it's 0. We can just release it or destroy it manually.
        // But since we want to be safe, if we set refcount to 1 artificially before close...
        // Actually, kobject_release only destroys if it transitions from 1 to 0. 
        // If refcount is 0, we must call the destructor manually.
        if (h0 == HANDLE_INVALID) {
            ipc_endpoint_destroy(&ep0->kobj);
        }
        if (h1 == HANDLE_INVALID) {
            ipc_endpoint_destroy(&ep1->kobj);
        }
        return ERR_NO_MEMORY;
    }
    
    if (!copy_to_user(out0, &h0, sizeof(handle_t)) || 
        !copy_to_user(out1, &h1, sizeof(handle_t))) {
        // If we fail here, handles were already created.
        // We must roll back.
        handle_close(&p->handles, h0);
        handle_close(&p->handles, h1);
        kobject_release(&ep0->kobj);
        kobject_release(&ep1->kobj);
        return ERR_INVALID_ARGS;
    }
    
    // Release the initial references held by kobject_init
    kobject_release(&ep0->kobj);
    kobject_release(&ep1->kobj);
    
    return ERR_OK;
}

err_t sys_ipc_send(handle_t ep_handle, const void* buffer, uint32_t size, const handle_t* handles, uint32_t num_handles) {
    extern void kernel_print(const char*);
    kernel_print("[TEST] sys_ipc_send called!\n");
    if (size > MAX_IPC_MSG_SIZE || num_handles > MAX_IPC_HANDLES) return ERR_INVALID_ARGS;
    
    if (size > 0 && !validate_user_ptr(buffer, size)) return ERR_INVALID_ARGS;
    if (num_handles > 0 && !validate_user_ptr(handles, num_handles * sizeof(handle_t))) return ERR_INVALID_ARGS;
    
    struct process* p = thread_get_current()->owner;
    
    struct kobject* obj = handle_lookup(&p->handles, ep_handle, HANDLE_RIGHT_WRITE);
    if (!obj) return ERR_NO_RIGHTS;
    
    if (obj->type != KOBJECT_IPC_ENDPOINT) {
        kobject_release(obj);
        return ERR_INVALID_ARGS;
    }
    
    struct ipc_endpoint* ep = (struct ipc_endpoint*)obj;
    struct ipc_channel* chan = ep->channel;
    
    uint32_t peer_idx = ep->index ^ 1;
    
    // Allocate message
    struct ipc_message* msg = kmalloc(sizeof(struct ipc_message) + size);
    if (!msg) {
        kobject_release(obj);
        return ERR_NO_MEMORY;
    }
    
    msg->next = NULL;
    msg->payload_size = size;
    msg->num_handles = 0;
    
    if (size > 0) {
        if (!copy_from_user(msg->payload, buffer, size)) {
            kfree(msg);
            kobject_release(obj);
            return ERR_INVALID_ARGS;
        }
    }
    
    err_t transfer_err = ERR_OK;
    
    // Resolve transferred handles transactionally
    if (num_handles > 0) {
        for (uint32_t i = 0; i < num_handles; i++) {
            handle_t h;
            if (!copy_from_user(&h, &handles[i], sizeof(handle_t))) {
                transfer_err = ERR_INVALID_ARGS;
                break;
            }
            struct kobject* trans_obj = handle_lookup(&p->handles, h, HANDLE_RIGHT_TRANSFER);
            if (!trans_obj) {
                transfer_err = ERR_NO_RIGHTS;
                break;
            }
            msg->handles[i] = trans_obj;
            msg->num_handles++;
        }
    }
    
    if (transfer_err != ERR_OK) {
        free_message(msg);
        kobject_release(obj);
        return transfer_err;
    }
    
    // Now lock channel and enqueue
    spinlock_acquire(&chan->lock);
    
    if (!chan->endpoint_open[peer_idx]) {
        spinlock_release(&chan->lock);
        free_message(msg);
        kobject_release(obj);
        return ERR_PEER_CLOSED;
    }
    
    struct ipc_queue* dest_q = &chan->queues[peer_idx];
    
    if (dest_q->count >= MAX_IPC_QUEUE_DEPTH || dest_q->bytes + size > MAX_IPC_QUEUE_BYTES) {
        spinlock_release(&chan->lock);
        free_message(msg);
        kobject_release(obj);
        return ERR_WOULD_BLOCK;
    }
    
    // Enqueue
    if (dest_q->tail) {
        dest_q->tail->next = msg;
    } else {
        dest_q->head = msg;
    }
    dest_q->tail = msg;
    dest_q->count++;
    dest_q->bytes += size;
    
    spinlock_release(&chan->lock);
    
    kobject_release(obj);
    return ERR_OK;
}

err_t sys_ipc_recv(handle_t ep_handle, void* buffer, uint32_t* size_out, handle_t* handles, uint32_t* num_handles_out) {
    extern void kernel_print(const char*);
    kernel_print("[TEST] sys_ipc_recv called!\n");
    if (!size_out || !num_handles_out) return ERR_INVALID_ARGS;
    uint32_t user_buf_size = 0;
    uint32_t user_hnd_count = 0;
    if (!copy_from_user(&user_buf_size, size_out, sizeof(uint32_t))) return ERR_INVALID_ARGS;
    if (!copy_from_user(&user_hnd_count, num_handles_out, sizeof(uint32_t))) return ERR_INVALID_ARGS;
    
    if (user_buf_size > 0 && !validate_user_ptr(buffer, user_buf_size)) return ERR_INVALID_ARGS;
    if (user_hnd_count > 0 && !validate_user_ptr(handles, user_hnd_count * sizeof(handle_t))) return ERR_INVALID_ARGS;
    
    struct process* p = thread_get_current()->owner;
    
    struct kobject* obj = handle_lookup(&p->handles, ep_handle, HANDLE_RIGHT_READ);
    if (!obj) return ERR_NO_RIGHTS;
    
    if (obj->type != KOBJECT_IPC_ENDPOINT) {
        kobject_release(obj);
        return ERR_INVALID_ARGS;
    }
    
    struct ipc_endpoint* ep = (struct ipc_endpoint*)obj;
    struct ipc_channel* chan = ep->channel;
    uint32_t my_idx = ep->index;
    
    spinlock_acquire(&chan->lock);
    
    struct ipc_queue* my_q = &chan->queues[my_idx];
    
    if (my_q->count == 0) {
        bool peer_open = chan->endpoint_open[my_idx ^ 1];
        spinlock_release(&chan->lock);
        kobject_release(obj);
        return peer_open ? ERR_WOULD_BLOCK : ERR_PEER_CLOSED;
    }
    
    struct ipc_message* msg = my_q->head;
    
    // Check if userspace buffers are large enough
    if (msg->payload_size > user_buf_size || msg->num_handles > user_hnd_count) {
        spinlock_release(&chan->lock);
        kobject_release(obj);
        
        // Write out the required sizes so userspace can re-allocate and try again
        uint32_t p_size = msg->payload_size;
        uint32_t h_count = msg->num_handles;
        copy_to_user(size_out, &p_size, sizeof(uint32_t));
        copy_to_user(num_handles_out, &h_count, sizeof(uint32_t));
        
        return ERR_INVALID_ARGS; // Or maybe ERR_OUT_OF_BOUNDS? Let's use ERR_INVALID_ARGS for buffer too small.
    }
    
    // Dequeue
    my_q->head = msg->next;
    if (!my_q->head) my_q->tail = NULL;
    my_q->count--;
    my_q->bytes -= msg->payload_size;
    
    spinlock_release(&chan->lock);
    
    kobject_release(obj);
    
    // Now install handles and copy data
    err_t ret = ERR_OK;
    
    // Copy payload
    if (msg->payload_size > 0) {
        if (!copy_to_user(buffer, msg->payload, msg->payload_size)) {
            // Rollback is impossible here since we dequeued it and maybe partially wrote to user.
            // But we must at least clean up the message and not leak kernel memory!
            free_message(msg);
            return ERR_INVALID_ARGS;
        }
    }
    
    // Install handles transactionally
    uint32_t installed_handles = 0;
    handle_t local_handles[16]; // MAX_IPC_HANDLES is 16
    
    if (msg->num_handles > 0) {
        for (uint32_t i = 0; i < msg->num_handles; i++) {
            // Note: Since this is IPC, we give full rights to the receiver for now.
            // In a real system, rights would be attached to the transferred object metadata in the message.
            uint32_t rights = HANDLE_RIGHT_READ | HANDLE_RIGHT_WRITE | HANDLE_RIGHT_TRANSFER | HANDLE_RIGHT_DUPLICATE | HANDLE_RIGHT_CLOSE | HANDLE_RIGHT_MAP;
            handle_t new_h = handle_create(&p->handles, msg->handles[i], rights);
            extern void print_hex(uint64_t val);
            extern void kernel_print(const char* str);
            kernel_print("[TEST] IPC recv installed handle: ");
            print_hex(new_h);
            kernel_print("\n");
            
            if (new_h == HANDLE_INVALID) {
                // Rollback! We must close the handles we just installed.
                for (uint32_t j = 0; j < installed_handles; j++) {
                    handle_close(&p->handles, local_handles[j]);
                }
                
                // The message has already been dequeued. It's lost to the receiver.
                free_message(msg);
                return ERR_NO_MEMORY;
            }
            
            if (!copy_to_user(&handles[i], &new_h, sizeof(handle_t))) {
                handle_close(&p->handles, new_h);
                for (uint32_t j = 0; j < installed_handles; j++) {
                    handle_close(&p->handles, local_handles[j]);
                }
                free_message(msg);
                return ERR_INVALID_ARGS;
            }
            
            local_handles[installed_handles] = new_h;
            installed_handles++;
            
            // The handle table now holds a reference. We must release the reference that the queue held.
            kobject_release(msg->handles[i]);
        }
        
        // Ensure msg->num_handles doesn't cause double-release in free_message since we already released them
        msg->num_handles = 0;
    }
    
    uint32_t p_size = msg->payload_size;
    copy_to_user(size_out, &p_size, sizeof(uint32_t));
    copy_to_user(num_handles_out, &installed_handles, sizeof(uint32_t));
    
    free_message(msg);
    return ERR_OK;
}
