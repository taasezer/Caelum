#include <stdint.h>
#include "smp.h"

#define MSR_EFER  0xC0000080
#define MSR_STAR  0xC0000081
#define MSR_LSTAR 0xC0000082
#define MSR_FMASK 0xC0000084

#define EFER_SCE  1

extern void syscall_entry(void);
extern void kernel_print(const char* str);
extern void print_hex(uint64_t val);

struct syscall_frame {
    uint64_t r15, r14, r13, r12, r11, r10, r9, r8;
    uint64_t rbp, rdi, rsi, rdx, rcx, rbx, rax;
    uint64_t rip;
    uint64_t cs;
    uint64_t rflags;
    uint64_t rsp;
    uint64_t ss;
};

static inline void wrmsr(uint32_t msr, uint64_t val) {
    uint32_t lo = (uint32_t)val;
    uint32_t hi = (uint32_t)(val >> 32);
    __asm__ volatile ("wrmsr" : : "c"(msr), "a"(lo), "d"(hi));
}

static inline uint64_t rdmsr(uint32_t msr) {
    uint32_t lo, hi;
    __asm__ volatile ("rdmsr" : "=a"(lo), "=d"(hi) : "c"(msr));
    return ((uint64_t)hi << 32) | lo;
}

void syscall_init_cpu(void) {
    // Enable SCE (System Call Extensions) in EFER
    uint64_t efer = rdmsr(MSR_EFER);
    efer |= EFER_SCE;
    wrmsr(MSR_EFER, efer);

    // Set STAR
    // SYSRET CS = 0x10 + 16 = 0x20
    // SYSCALL CS = 0x08
    uint64_t star = ((uint64_t)0x10 << 48) | ((uint64_t)0x08 << 32);
    wrmsr(MSR_STAR, star);

    // Set LSTAR
    wrmsr(MSR_LSTAR, (uint64_t)syscall_entry);

    // Set FMASK (Mask IF, TF, DF, AC, NT, IOPL upon entry)
    // IF=0x200, TF=0x100, DF=0x400, IOPL=0x3000, NT=0x4000, AC=0x40000
    wrmsr(MSR_FMASK, 0x47700);
}

#include "../../include/syscall.h"
#include "../../include/error.h"
#include "../../include/thread.h"
#include "../../include/process.h"
#include "../../include/ipc.h"

#include "../../include/vmm.h"
#include "../../include/handle.h"
#include "../../include/uaccess.h"

// Returns 1 if valid, 0 if invalid
int validate_user_ptr(const void* ptr, uint64_t size) {
    if (size == 0) return 1;
    
    uint64_t start = (uint64_t)ptr;
    uint64_t end = start + size - 1;
    
    if (end < start) {
        kernel_print("[VALIDATE] Overflow: start=");
        print_hex(start);
        kernel_print("\n");
        return 0;
    }
    
    if (end > 0x00007FFFFFFFFFFF) {
        kernel_print("[VALIDATE] Out of bounds: start=");
        print_hex(start);
        kernel_print(" end=");
        print_hex(end);
        kernel_print("\n");
        return 0;
    }
    
    return 1;
}

// Memory System Calls

static int64_t sys_vmo_create(uint64_t size, handle_t* out_handle) {
    kernel_print("[TEST] sys_vmo_create called!\n");
    if (size == 0) {
        kernel_print("[TEST] vmo_create failed: size 0\n");
        return ERR_INVALID_ARGS;
    }
    // Round size up to nearest page
    size = (size + 4095) & ~4095ULL;
    
    thread_t* current = thread_get_current();
    if (!current || !current->owner) {
        kernel_print("[TEST] vmo_create failed: no owner\n");
        return ERR_INTERNAL;
    }
    
    vmo_t* vmo = vmo_create_anon(size);
    if (!vmo) {
        kernel_print("[TEST] vmo_create failed: vmo_create_anon returned NULL\n");
        return ERR_NO_MEMORY;
    }
    
    // Create handle with all rights
    handle_t h = handle_create(&current->owner->handles, &vmo->kobj, HANDLE_RIGHT_READ | HANDLE_RIGHT_WRITE | HANDLE_RIGHT_MAP | HANDLE_RIGHT_DUPLICATE | HANDLE_RIGHT_TRANSFER | HANDLE_RIGHT_CLOSE);
    
    // We can release our local ref now that the handle table holds one
    kobject_release(&vmo->kobj);
    
    if (h == HANDLE_INVALID) return ERR_NO_RESOURCES;
    
    if (!copy_to_user(out_handle, &h, sizeof(handle_t))) {
        handle_close(&current->owner->handles, h);
        return ERR_FAULT;
    }
    
    return ERR_OK;
}

static int64_t sys_vmo_map(handle_t vmo_handle, uint64_t vaddr, uint64_t size, uint32_t prot, uint64_t offset, uint64_t* out_vaddr) {
    kernel_print("[TEST] sys_vmo_map called!\n");
    if (size == 0) {
        kernel_print("[TEST] vmo_map failed: size 0\n");
        return ERR_INVALID_ARGS;
    }
    // Round size up
    size = (size + 4095) & ~4095ULL;
    
    extern void print_hex(uint64_t val);
    kernel_print("[TEST] Mapping VMO handle: ");
    print_hex(vmo_handle);
    kernel_print("\n");
    
    thread_t* current = thread_get_current();
    if (!current || !current->owner || !current->owner->space) {
        kernel_print("[TEST] vmo_map failed: no space\n");
        return ERR_INTERNAL;
    }
    
    if (!validate_user_ptr(out_vaddr, sizeof(uint64_t))) {
        kernel_print("[TEST] vmo_map failed: bad out_vaddr\n");
        return ERR_INVALID_ARGS;
    }
    uint32_t required_rights = HANDLE_RIGHT_MAP;
    if (prot & VM_PROT_READ) required_rights |= HANDLE_RIGHT_READ;
    if (prot & VM_PROT_WRITE) required_rights |= HANDLE_RIGHT_WRITE;
    
    // Always add user permission for user mappings
    prot |= VM_PROT_USER;
    
    struct kobject* obj = handle_lookup(&current->owner->handles, vmo_handle, required_rights);
    if (!obj) {
        kernel_print("[TEST] vmo_map failed: lookup failed\n");
        return ERR_BAD_HANDLE;
    }
    
    if (obj->type != KOBJECT_VM) {
        kobject_release(obj);
        kernel_print("[TEST] vmo_map failed: not VMO\n");
        return ERR_BAD_HANDLE;
    }
    
    vmo_t* vmo = (vmo_t*)obj;
    vm_space_t* space = current->owner->space;
    
    uint64_t target_vaddr = vaddr;
    if (target_vaddr == 0) {
        spinlock_acquire(&space->lock);
        target_vaddr = vmm_find_free_region(space, size);
        spinlock_release(&space->lock);
        if (target_vaddr == 0) {
            kobject_release(obj);
            return ERR_NO_MEMORY;
        }
    }
    
    kernel_print("[TEST] vmm_map args: vaddr=");
    print_hex(target_vaddr);
    kernel_print(" size=");
    print_hex(size);
    kernel_print(" prot=");
    print_hex(prot);
    kernel_print(" offset=");
    print_hex(offset);
    kernel_print(" vmo->size=");
    print_hex(vmo->size);
    kernel_print("\n");
    
    // Map it
    int res = vmm_map(space, target_vaddr, size, prot, vmo, offset);
    
    kobject_release(obj);
    
    if (res == 0) {
        if (!copy_to_user(out_vaddr, &target_vaddr, sizeof(uint64_t))) {
            kernel_print("[TEST] vmo_map failed: copy_to_user fault\n");
            vmm_unmap(space, target_vaddr, size);
            return ERR_FAULT;
        }
        return ERR_OK;
    }
    
    kernel_print("[TEST] vmo_map failed: vmm_map returned ");
    print_hex(res);
    kernel_print("\n");
    return ERR_INVALID_ARGS; // Map failed for some reason
}

static int64_t sys_vmm_unmap(uint64_t vaddr, uint64_t size) {
    thread_t* current = thread_get_current();
    if (!current || !current->owner) return ERR_INTERNAL;
    
    if (size == 0) return ERR_INVALID_ARGS;
    size = (size + 4095) & ~4095ULL;
    
    int res = vmm_unmap(current->owner->space, vaddr, size);
    if (res != 0) return ERR_INVALID_ARGS;
    return ERR_OK;
}

// Foundational System Calls
static int64_t sys_yield(void) {
    // Basic stub for sys_yield until scheduler is implemented
    return ERR_OK;
}

static int64_t sys_exit(int64_t status) {
    thread_t* current = thread_get_current();
    if (current) {
        // This marks thread as DEAD and cleans up owner process references
        thread_exit(current);
        
        // Clear the CPU's current thread pointer so we don't hold a dangling reference
        uint32_t lo, hi;
        __asm__ volatile ("rdmsr" : "=a"(lo), "=d"(hi) : "c"(0xC0000101)); // MSR_GS_BASE
        uint64_t gs_base = ((uint64_t)hi << 32) | lo;
        thread_t** current_thread_ptr = (thread_t**)(gs_base + 16);
        *current_thread_ptr = NULL;
        
        // Switch to the graveyard stack to safely release the thread
        struct cpu_local_data* cld = (struct cpu_local_data*)gs_base;
        uint64_t graveyard_rsp = cld->graveyard_stack_top;
        
        extern void thread_reap_and_halt(thread_t* thread, uint64_t new_rsp);
        thread_reap_and_halt(current, graveyard_rsp);
    }
    return ERR_INTERNAL;
}

static int64_t sys_feature_check(uint64_t category, uint64_t feature) {
    if (category == FEATURE_CATEGORY_SYSCALL_FAMILY) {
        switch (feature) {
            case SYSCALL_FAMILY_PROCESS:
            case SYSCALL_FAMILY_THREAD:
            case SYSCALL_FAMILY_SYSINFO:
            case SYSCALL_FAMILY_IPC:
            case SYSCALL_FAMILY_MEMORY:
                return 1; // Supported
            default:
                return 0; // Not supported
        }
    }
    return ERR_NOT_SUPPORTED;
}

void syscall_handler(struct syscall_frame* frame) {
    uint64_t syscall_num = frame->rax;
    int64_t result = ERR_NOT_SUPPORTED;
    
    switch (syscall_num) {
        case SYS_YIELD:
            result = sys_yield();
            break;
        case SYS_EXIT:
            result = sys_exit((int64_t)frame->rdi);
            break;
        case SYS_FEATURE_CHECK:
            result = sys_feature_check(frame->rdi, frame->rsi);
            break;
        case SYS_IPC_CREATE:
            result = sys_ipc_create((handle_t*)frame->rdi, (handle_t*)frame->rsi);
            break;
        case SYS_VMO_CREATE:
            result = sys_vmo_create(frame->rdi, (handle_t*)frame->rsi);
            break;
        case SYS_VMO_MAP:
            kernel_print("[TEST] syscall frame r10="); print_hex(frame->r10); kernel_print(" r8="); print_hex(frame->r8); kernel_print("\n");
            result = sys_vmo_map((handle_t)frame->rdi, frame->rsi, frame->rdx, (uint32_t)frame->r10, frame->r8, (uint64_t*)frame->r9);
            break;
        case SYS_VMM_UNMAP:
            result = sys_vmm_unmap(frame->rdi, frame->rsi);
            break;
        case SYS_IPC_SEND:
            result = sys_ipc_send((handle_t)frame->rdi, (const void*)frame->rsi, (uint32_t)frame->rdx, (const handle_t*)frame->r10, (uint32_t)frame->r8);
            break;
        case SYS_IPC_RECV:
            kernel_print("[TEST] Thread calling SYS_IPC_RECV\n");
            result = sys_ipc_recv((handle_t)frame->rdi, (void*)frame->rsi, (uint32_t*)frame->rdx, (handle_t*)frame->r10, (uint32_t*)frame->r8);
            kernel_print("[TEST] Thread returned from SYS_IPC_RECV\n");
            break;
        default:
            kernel_print("Unknown syscall: ");
            print_hex(syscall_num);
            result = ERR_NOT_SUPPORTED;
            break;
    }
    if (result < 0 && result != ERR_OK) {
        kernel_print("[SYSCALL ERROR] Syscall ");
        print_hex(syscall_num);
        kernel_print(" failed with code ");
        print_hex((uint64_t)result);
        kernel_print("\n");
    }
    
    frame->rax = (uint64_t)result;
}
