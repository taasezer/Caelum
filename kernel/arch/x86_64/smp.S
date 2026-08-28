.intel_syntax noprefix

.section .text
.global ap_trampoline
.extern init_gdt
.extern init_idt
.extern idt_descriptor
.extern os_cr3
.extern ap_main

ap_trampoline:
    # We are in 64-bit mode. RDI points to struct limine_smp_info.
    # struct limine_smp_info { u32 pid, u32 lapic, u64 res, u64 goto_addr, u64 extra_arg }
    # offset of extra_argument is 24
    mov rsi, [rdi + 24] # rsi = struct cpu_local_data*

    # Set up stack. stack_top is at offset 8 in cpu_local_data
    # struct cpu_local_data { u32 cpu_id, u32 lapic_id, u64 stack_top }
    mov rsp, [rsi + 8]

    # Load OS page tables
    mov rax, [rip + os_cr3]
    mov cr3, rax

    # Save cpu_local_data pointer on the stack across calls
    push rsi

    # Initialize GDT (this also reloads segments)
    call init_gdt

    # Enable SSE (CR4.OSFXSR and CR4.OSXMMEXCPT)
    mov rax, cr4
    or rax, (1 << 9) | (1 << 10)
    mov cr4, rax

    # Ensure FPU is enabled (CR0.MP = 1, CR0.EM = 0, CR0.TS = 0)
    mov rax, cr0
    or rax, (1 << 1)
    and rax, ~( (1 << 2) | (1 << 3) )
    mov cr0, rax

    # Load IDT descriptor (IDT is already populated by BSP)
    lidt [rip + idt_descriptor]

    # Restore cpu_local_data pointer to RDI
    pop rdi

    # Setup GS base for CPU-local storage
    mov rcx, 0xC0000101
    mov rax, rdi
    mov rdx, rdi
    shr rdx, 32
    wrmsr

    mov rcx, 0xC0000102
    wrmsr

    # Call C entry point
    call ap_main

.ap_halt:
    cli
    hlt
    jmp .ap_halt
