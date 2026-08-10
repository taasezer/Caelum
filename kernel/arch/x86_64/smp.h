#ifndef SMP_H
#define SMP_H

#include <stdint.h>
#include <stddef.h>

struct limine_smp_info;

struct cpu_local_data {
    uint32_t cpu_id;
    uint32_t lapic_id;
    uint64_t stack_top;
};

void smp_init(void);
void ap_main(struct cpu_local_data* cld);

#endif
