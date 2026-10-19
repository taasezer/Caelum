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

    # Int 32 (0x20) Dummy handler
    lea rax, [rip + isr32]
    lea rdi, [rip + idt_table]
    add rdi, 32 * 16
    mov rcx, rax
    mov [rdi], cx
    mov word ptr [rdi + 2], 0x08
    mov word ptr [rdi + 4], 0x8e00
    shr rcx, 16
    mov [rdi + 6], cx
    shr rcx, 16
    mov [rdi + 8], ecx
    mov dword ptr [rdi + 12], 0

    # Int 34 (0x22) Reschedule IPI handler
    lea rax, [rip + isr34]
    lea rdi, [rip + idt_table]
    add rdi, 34 * 16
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
    
    # Check if we came from Ring 3 by testing CS on stack
    # Error code is at RSP+0, RIP at RSP+8, CS at RSP+16
    test qword ptr [rsp + 16], 3
    jz .pf_from_kernel
    swapgs
.pf_from_kernel:
    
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
    
    # If unhandled, check if there's a recovery hook in cpu_local_data (offset 56)
    # Using gs segment register directly
    mov r8, gs:[56]
    cmp r8, 0
    je .pf_panic
    
    # Yes! Recovery. Modifying stack RIP to jump to the recovery handler.
    # The recovery handler will clear the hook and return an error code itself.
    # The RIP on stack is at rsp + 15*8 + 8(error code) = rsp + 128
    mov [rsp + 128], r8
    
    # Also pass the error code in the saved RAX register (rsp + 112)
    mov [rsp + 112], rax
    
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
    
    # Check if returning to Ring 3 — if so, swapgs back
    test qword ptr [rsp + 8], 3
    jz .pf_iret
    swapgs
.pf_iret:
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
    # Check if we came from Ring 3 (CS at RSP+8 for no-error-code interrupt)
    test qword ptr [rsp + 8], 3
    jz .tlb_from_kernel
    swapgs
.tlb_from_kernel:
    # We must save caller-saved registers and align the stack.
    push rax
    push rcx
    push rdx
    push rsi
    push rdi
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
    pop rdi
    pop rsi
    pop rdx
    pop rcx
    pop rax
    
    # Check if returning to Ring 3
    test qword ptr [rsp + 8], 3
    jz .tlb_iret
    swapgs
.tlb_iret:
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

.global isr32
.extern timer_interrupt_handler
.align 16
isr32:
    # CPU pushed: SS, RSP, RFLAGS, CS, RIP (No Error Code)
    
    # Check if we came from Ring 3 (CS at RSP+8)
    test qword ptr [rsp + 8], 3
    jz .timer_from_kernel
    swapgs
.timer_from_kernel:
    
    # Push all general purpose registers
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
    
    # Pass pointer to interrupt frame as first argument
    mov rdi, rsp
    
    # Align stack to 16-bytes
    mov rax, rsp
    and rsp, -16
    sub rsp, 8
    push rax
    
    # Call C handler
    call timer_interrupt_handler
    
    # Restore unaligned stack
    pop rsp
    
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
    
    # Check if returning to Ring 3
    test qword ptr [rsp + 8], 3
    jz .timer_iret
    swapgs
.timer_iret:
    iretq

.global isr34
.extern resched_ipi_handler
.align 16
isr34:
    # Reschedule IPI has no error code
    test qword ptr [rsp + 8], 3
    jz .resched_from_kernel
    swapgs
.resched_from_kernel:
    push rax
    push rcx
    push rdx
    push rsi
    push rdi
    push r8
    push r9
    push r10
    push r11

    # Stack alignment
    mov rax, rsp
    and rsp, -16
    sub rsp, 8
    push rax

    call resched_ipi_handler

    pop rsp

    pop r11
    pop r10
    pop r9
    pop r8
    pop rdi
    pop rsi
    pop rdx
    pop rcx
    pop rax

    test qword ptr [rsp + 8], 3
    jz .resched_iret
    swapgs
.resched_iret:
    iretq

.global load_idt
load_idt:
    lidt [rip + idt_descriptor]
    ret
