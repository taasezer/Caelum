#ifndef SMP_H
#define SMP_H

#include <stdint.h>
#include <stddef.h>
#include <stdbool.h>

struct limine_smp_info;

struct thread;

// Phase 48: Maximum number of CPUs supported
#define MAX_CPUS 64

// Phase 48: Reschedule IPI vector
#define RESCHED_IPI_VECTOR 34

struct tss {
    uint32_t reserved0;
    uint64_t rsp0;
    uint64_t rsp1;
    uint64_t rsp2;
    uint64_t reserved1;
    uint64_t ist1, ist2, ist3, ist4, ist5, ist6, ist7;
    uint64_t reserved2;
    uint16_t reserved3;
    uint16_t iopb_offset;
} __attribute__((packed));

struct gdt_ptr {
    uint16_t limit;
    uint64_t base;
} __attribute__((packed));

// Phase 48/49: Per-CPU runqueue
struct run_queue {
    // NORMAL class: sorted linked list by vruntime (lowest first)
    struct thread* normal_head;
    uint32_t normal_count;
    uint32_t bg_count;
    uint64_t normal_weight_sum;
    
    // BACKGROUND class: FIFO
    struct thread* bg_head;
    struct thread* bg_tail;
    
    // Per-CPU vruntime baseline
    uint64_t local_min_vruntime;
};


struct cpu_local_data {
    // ========== DO NOT REORDER THESE FIELDS ==========
    // Hard-coded assembly offsets depend on this exact layout:
    //   gs:[0]  = cpu_id       (smp.S, thread.c)
    //   gs:[8]  = stack_top    (smp.S)
    //   gs:[16] = current_thread (syscall.S, thread.c)
    //   gs:[24] = prev_thread  (thread.c)
    //   gs:[32] = scratch_rsp  (syscall.S)
    //   gs:[40] = graveyard_stack_top (thread.c)
    //   gs:[48] = numa_node_id (numa.c)
    //   gs:[56] = fault_recovery_rip (idt.S isr14)
    uint32_t cpu_id;                         //  0
    uint32_t lapic_id;                       //  4
    uint64_t stack_top;                      //  8
    
    // Phase 26: Context switching tracking
    struct thread* current_thread;           // 16
    struct thread* prev_thread;              // 24 (Phase 46: Deferred enqueue)
    
    // Phase 27: Syscall scratch space for user RSP
    uint64_t scratch_rsp;                    // 32
    
    // Phase 26: Safe thread termination stack
    uint64_t graveyard_stack_top;            // 40

    // Phase 34: NUMA architecture
    uint32_t numa_node_id;                   // 48
    
    // Phase 42: Safe user memory copy recovery
    uint64_t fault_recovery_rip;             // 56
    // ========== END OF OFFSET-CRITICAL FIELDS ==========
    
    // Phase 48: Per-CPU scheduling state (appended safely after offset-critical fields)
    struct run_queue rq;                     // Per-CPU runqueue
    volatile uint32_t needs_resched;         // Reschedule pending flag
    volatile uint32_t scheduler_ready;       // Set to 1 when CPU is scheduler-ready
    
    // Per-CPU GDT and TSS (must remain at end due to variable-like usage)
    uint64_t gdt[7];
    struct tss tss;
};

// Phase 48: Global CPU tracking
extern struct cpu_local_data* all_cpu_data[MAX_CPUS];
extern uint32_t online_cpu_count;

void smp_init(void);
void ap_main(struct cpu_local_data* cld);
uint32_t smp_get_current_node(void);
uint32_t lapic_read(uint32_t reg);
void lapic_write(uint32_t reg, uint32_t val);

// Phase 48: Get cpu_local_data for current CPU
static inline struct cpu_local_data* get_cpu_local(void) {
    uint32_t lo, hi;
    __asm__ volatile ("rdmsr" : "=a"(lo), "=d"(hi) : "c"(0xC0000101));
    return (struct cpu_local_data*)(((uint64_t)hi << 32) | lo);
}

_Static_assert(__builtin_offsetof(struct cpu_local_data, cpu_id) == 0, "cpu_id must be offset 0");
_Static_assert(__builtin_offsetof(struct cpu_local_data, lapic_id) == 4, "lapic_id must be offset 4");
_Static_assert(__builtin_offsetof(struct cpu_local_data, stack_top) == 8, "stack_top must be offset 8");
_Static_assert(__builtin_offsetof(struct cpu_local_data, current_thread) == 16, "current_thread must be offset 16");
_Static_assert(__builtin_offsetof(struct cpu_local_data, prev_thread) == 24, "prev_thread must be offset 24");
_Static_assert(__builtin_offsetof(struct cpu_local_data, scratch_rsp) == 32, "scratch_rsp must be offset 32");
_Static_assert(__builtin_offsetof(struct cpu_local_data, graveyard_stack_top) == 40, "graveyard_stack_top must be offset 40");
_Static_assert(__builtin_offsetof(struct cpu_local_data, numa_node_id) == 48, "numa_node_id must be offset 48");
_Static_assert(__builtin_offsetof(struct cpu_local_data, fault_recovery_rip) == 56, "fault_recovery_rip must be offset 56");
_Static_assert(__builtin_offsetof(struct cpu_local_data, rq) == 64, "rq must be offset 64");
_Static_assert(__builtin_offsetof(struct cpu_local_data, needs_resched) == 112, "needs_resched must be offset 112");
_Static_assert(__builtin_offsetof(struct cpu_local_data, scheduler_ready) == 116, "scheduler_ready must be offset 116");
_Static_assert(__builtin_offsetof(struct cpu_local_data, gdt) == 120, "gdt must be offset 120");
_Static_assert(__builtin_offsetof(struct cpu_local_data, tss) == 176, "tss must be offset 176");
_Static_assert(sizeof(struct cpu_local_data) == 280, "cpu_local_data size must be 280 bytes");
_Static_assert(sizeof(struct cpu_local_data) <= 2048, "cpu_local_data must fit within KMALLOC_MAX_SIZE (2048)");

#endif

