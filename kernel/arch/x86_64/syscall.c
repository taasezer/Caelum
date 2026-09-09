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

// Returns 1 if valid, 0 if invalid
int validate_user_ptr(const void* ptr, uint64_t size) {
    if (size == 0) return 1; // Zero-sized reads are trivially valid
    
    uint64_t start = (uint64_t)ptr;
    uint64_t end = start + size - 1; // Highest byte accessed
    
    // Check for overflow
    if (end < start) return 0;
    
    // Kernel space starts at 0xFFFF800000000000
    // The highest valid userspace canonical address is 0x00007FFFFFFFFFFF
    if (end > 0x00007FFFFFFFFFFF) return 0;
    
    return 1;
}

// Foundational System Calls
static int64_t sys_yield(void) {
    thread_t* current = thread_get_current();
    if (!current) return ERR_INTERNAL;
    
    // For now, in a non-preemptive environment without a full scheduler loop,
    // yielding might just return to user space or invoke a basic scheduler switch.
    // We will just return ERR_OK to prove the syscall works.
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
        case SYS_IPC_SEND:
            result = sys_ipc_send((handle_t)frame->rdi, (const void*)frame->rsi, (uint32_t)frame->rdx, (const handle_t*)frame->r10, (uint32_t)frame->r8);
            break;
        case SYS_IPC_RECV:
            result = sys_ipc_recv((handle_t)frame->rdi, (void*)frame->rsi, (uint32_t*)frame->rdx, (handle_t*)frame->r10, (uint32_t*)frame->r8);
            break;
        default:
            kernel_print("Unknown syscall: ");
            print_hex(syscall_num);
            result = ERR_NOT_SUPPORTED;
            break;
    }
    
    frame->rax = (uint64_t)result;
}
