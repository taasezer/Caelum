#include "../include/error.h"

extern void kernel_print(const char*);

static void print_uint64_hex(uint64_t val) {
    char buf[19];
    buf[0] = '0'; buf[1] = 'x';
    for (int i = 0; i < 16; i++) {
        uint8_t nibble = (val >> (60 - i * 4)) & 0xF;
        buf[2 + i] = nibble < 10 ? '0' + nibble : 'A' + (nibble - 10);
    }
    buf[18] = '\0';
    kernel_print(buf);
}

void kernel_panic(const char* message, const char* file, int line) {
    // 1. Disable local interrupts immediately
    __asm__ volatile ("cli");

    // 2. Output the panic message
    kernel_print("\n========================================\n");
    kernel_print("KERNEL PANIC\n");
    kernel_print("========================================\n");
    
    if (message) {
        kernel_print("MESSAGE: ");
        kernel_print(message);
        kernel_print("\n");
    }
    
    if (file) {
        kernel_print("FILE: ");
        kernel_print(file);
        kernel_print("\n");
        
        kernel_print("LINE: ");
        print_uint64_hex((uint64_t)line);
        kernel_print("\n");
    }
    
    kernel_print("========================================\n");
    kernel_print("SYSTEM HALTED.\n");

    // 3. Halt permanently
    while (1) {
        __asm__ volatile ("cli; hlt");
    }
}
