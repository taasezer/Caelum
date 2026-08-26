#ifndef SMP_H
#define SMP_H

#include <stdint.h>
#include <stddef.h>

struct limine_smp_info;

struct thread;

struct cpu_local_data {
    uint32_t cpu_id;
    uint32_t lapic_id;
    uint64_t stack_top;
    
    // Phase 26: Context switching tracking
    struct thread* current_thread;
    
    // Phase 27: Syscall scratch space for user RSP
    uint64_t scratch_rsp;
    
    // Phase 26: Safe thread termination stack
    uint8_t graveyard_stack[4096] __attribute__((aligned(16)));
};

void smp_init(void);
void ap_main(struct cpu_local_data* cld);

#endif
