.intel_syntax noprefix

.section .bss
.align 16
.global idt_table
idt_table:
    .zero 256 * 16 # 256 entries, 16 bytes each

.section .data
.align 8
idt_descriptor:
    .word 256 * 16 - 1
    .quad idt_table

.section .text
.global init_idt
init_idt:
    # We will just load the IDT with zero entries for now, 
    # except for a few we manually set up to prove it works.
    
    # Let's set up Int 3 (Breakpoint) to point to isr3
    lea rax, [rip + isr3]
    lea rdi, [rip + idt_table]
    add rdi, 3 * 16
    
    # IDT entry:
    # Offset 15:0
    mov rcx, rax
    mov [rdi], cx
    
    # Selector (0x08)
    mov word ptr [rdi + 2], 0x08
    
    # IST / Type / Attributes (0x8e00 for Interrupt Gate, Ring 0, Present)
    mov word ptr [rdi + 4], 0x8e00
    
    # Offset 31:16
    shr rcx, 16
    mov [rdi + 6], cx
    
    # Offset 63:32
    shr rcx, 16
    mov [rdi + 8], ecx
    
    # Reserved (0)
    mov dword ptr [rdi + 12], 0
    
    lidt [rip + idt_descriptor]
    ret

.global isr3
isr3:
    # Int 3 (Breakpoint) has no error code.
    # Output "CAELUM EXCEPTION" to COM1
    mov dx, 0x3f8
    mov al, 'C'
    out dx, al
    mov al, 'A'
    out dx, al
    mov al, 'E'
    out dx, al
    mov al, 'L'
    out dx, al
    mov al, 'U'
    out dx, al
    mov al, 'M'
    out dx, al
    mov al, ' '
    out dx, al
    mov al, 'E'
    out dx, al
    mov al, 'X'
    out dx, al
    mov al, 'C'
    out dx, al
    mov al, 'E'
    out dx, al
    mov al, 'P'
    out dx, al
    mov al, 'T'
    out dx, al
    mov al, 'I'
    out dx, al
    mov al, 'O'
    out dx, al
    mov al, 'N'
    out dx, al
    mov al, '\n'
    out dx, al

.hlt_loop:
    cli
    hlt
    jmp .hlt_loop

