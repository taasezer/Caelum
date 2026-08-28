.intel_syntax noprefix

.section .bss
.align 16
.global idt_table
idt_table:
    .zero 256 * 16 # 256 entries, 16 bytes each

.section .data
.align 8
.global idt_descriptor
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
    
    # Let's set up Int 14 (#PF Page Fault) to point to isr14
    lea rax, [rip + isr14]
    lea rdi, [rip + idt_table]
    add rdi, 14 * 16
    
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

    # Let's set up Int 253 (TLB IPI) to point to isr253
    lea rax, [rip + isr253]
    lea rdi, [rip + idt_table]
    add rdi, 253 * 16
    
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

    # Let's also set up Int 13 (GPF) to point to isr13
    lea rax, [rip + isr13]
    lea rdi, [rip + idt_table]
    add rdi, 13 * 16
    
    mov rcx, rax
    mov [rdi], cx
    mov word ptr [rdi + 2], 0x08
    mov word ptr [rdi + 4], 0x8e00
    shr rcx, 16
    mov [rdi + 6], cx
    shr rcx, 16
    mov [rdi + 8], ecx
    mov dword ptr [rdi + 12], 0

    # Load IDT on the BSP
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

.global isr14
.extern page_fault_handler
isr14:
    # CPU pushed: SS, RSP, RFLAGS, CS, RIP, ERROR_CODE
    
    # Push registers
    push rax
    push rcx
    push rdx
    push rbx
    push rbp
    push rsi
    push rdi
    push r8
    push r9
    push r10
    push r11
    push r12
    push r13
    push r14
    push r15
    
    # Arg 1: CR2 (faulting address)
    mov rdi, cr2
    
    # Arg 2: ERROR_CODE
    # Stack layout after pushes:
    # 15 registers * 8 = 120 bytes
    # Error code is at rsp + 120
    mov rsi, [rsp + 120]
    
    # Align stack to 16-bytes
    mov rax, rsp
    and rsp, -16
    sub rsp, 8
    push rax
    
    # Call C handler
    call page_fault_handler
    
    # Restore unaligned stack
    pop rsp
    
    # Check return
    cmp rax, 0
    je .pf_success
    
    # If unhandled, check if there's a recovery hook
    mov r8, [rip + test_fault_recovery_rip]
    cmp r8, 0
    je .pf_panic
    
    # Yes! Recovery. Store error code in actual_error and modify stack RIP
    mov [rip + test_fault_actual_error], rax
    
    # The RIP on stack is at rsp + 15*8 + 8(error code) = rsp + 128
    mov [rsp + 128], r8
    jmp .pf_success

.pf_success:
    
    # Restore registers
    pop r15
    pop r14
    pop r13
    pop r12
    pop r11
    pop r10
    pop r9
    pop r8
    pop rdi
    pop rsi
    pop rbp
    pop rbx
    pop rdx
    pop rcx
    pop rax
    
    # Pop error code
    add rsp, 8
    
    iretq

.pf_panic:
    # If unhandled, panic
    cli
    hlt
    jmp .pf_panic



.global isr253
.align 16
isr253:
    # TLB Shootdown IPI does not push an error code.
    # We must save caller-saved registers and align the stack.
    push rax
    push rcx
    push rdx
    push r8
    push r9
    push r10
    push r11
    
    # ABI stack alignment
    mov rax, rsp
    and rsp, -16
    sub rsp, 8
    push rax
    
    call tlb_shootdown_handler
    
    # Restore unaligned stack
    pop rsp
    
    pop r11
    pop r10
    pop r9
    pop r8
    pop rdx
    pop rcx
    pop rax
    iretq


.global isr13
.align 16
isr13:
    # Just print GPF and loop
    mov dx, 0x3f8
    mov al, 'G'
    out dx, al
    mov al, 'P'
    out dx, al
    mov al, 'F'
    out dx, al
    mov al, '\n'
    out dx, al
1:
    cli
    hlt
    jmp 1b
