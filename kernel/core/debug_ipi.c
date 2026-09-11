#include "../arch/x86_64/smp.h"
void debug_ipi(void) {
    extern void kernel_print(const char*);
    kernel_print("IPI RECEIVED!\n");
}
