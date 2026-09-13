#ifndef SMP_H
#define SMP_H

#include <stdint.h>
#include <stddef.h>

struct limine_smp_info;

struct thread;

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


struct cpu_local_data {
    uint32_t cpu_id;
    uint32_t lapic_id;
    uint64_t stack_top;
    
    // Phase 26: Context switching tracking
    struct thread* current_thread;
    struct thread* prev_thread; // Phase 46: Deferred enqueue tracking
    
    // Phase 27: Syscall scratch space for user RSP
    uint64_t scratch_rsp;
    
    // Phase 26: Safe thread termination stack
    uint64_t graveyard_stack_top;

    // Phase 34: NUMA architecture
    uint32_t numa_node_id;
    
    // Phase 42: Safe user memory copy recovery
    uint64_t fault_recovery_rip;
    
    // Per-CPU GDT and TSS
    uint64_t gdt[7];
    struct tss tss;
};

void smp_init(void);
void ap_main(struct cpu_local_data* cld);
uint32_t smp_get_current_node(void);

#endif
