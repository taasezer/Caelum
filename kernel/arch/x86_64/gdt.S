.intel_syntax noprefix


.section .data

.align 8
gdt_start:
    # Null descriptor (0x00)
    .quad 0

    # Kernel Code 64-bit (0x08)
    .word 0          # Limit (low)
    .word 0          # Base (low)
    .byte 0          # Base (middle)
    .byte 0b10011010 # Access (present, ring 0, executable, read/write)
    .byte 0b00100000 # Flags (long mode, page gran)
    .byte 0          # Base (high)

    # Kernel Data 64-bit (0x10)
    .word 0
    .word 0
    .byte 0
    .byte 0b10010010 # Access (present, ring 0, read/write)
    .byte 0
    .byte 0

    # User Data 64-bit (0x18)
    .word 0
    .word 0
    .byte 0
    .byte 0b11110010 # Access (present, ring 3, read/write)
    .byte 0
    .byte 0

    # User Code 64-bit (0x20)
    .word 0
    .word 0
    .byte 0
    .byte 0b11111010 # Access (present, ring 3, executable, read/write)
    .byte 0b00100000 
    .byte 0



gdt_end:

.align 8
gdt_descriptor:
    .word gdt_end - gdt_start - 1 # Limit
    .quad gdt_start               # Base

.section .text
.global init_gdt
init_gdt:
    lgdt [gdt_descriptor]
    
    # Reload data segments
    mov ax, 0x10
    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov ss, ax

    # Reload code segment via far jump (using retfq)
    # Push SS, RSP, RFLAGS, CS, RIP for iretq... or just push CS, RIP for retfq
    # x86_64 supports lretq which pops RIP and CS.
    
    push 0x08
    lea rax, [rip + .reload_cs]
    push rax
    retfq

.reload_cs:
    ret

