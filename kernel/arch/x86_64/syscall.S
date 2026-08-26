.intel_syntax noprefix

.section .text
.global syscall_entry
.extern syscall_handler

syscall_entry:
    // We enter in Ring 0, but RSP is still the userspace RSP!
    // We must use swapgs to access cpu_local_data and get the kernel stack.
    swapgs

    // Save userspace RSP to scratch_rsp (offset 24 in cpu_local_data)
    mov gs:[24], rsp

    // Load current_thread pointer from offset 16
    mov rsp, gs:[16]

    // Load kernel_stack_base from current_thread (offset 56)
    mov rsp, [rsp + 56]
    // The stack size allocated in thread.c is 8192 bytes
    add rsp, 8192

    // Save user SS (0x1B, User Data RPL=3)
    push 0x1b
    // Save user RSP
    push qword ptr gs:[24]
    // Save user RFLAGS (stored in r11 by syscall)
    push r11
    // Save user CS (0x23, User Code RPL=3)
    push 0x23
    // Save user RIP (stored in rcx by syscall)
    push rcx

    // Save general-purpose registers
    push rax
    push rbx
    push rcx
    push rdx
    push rsi
    push rdi
    push rbp
    push r8
    push r9
    push r10
    push r11
    push r12
    push r13
    push r14
    push r15

    // RDI = pointer to the saved frame (first arg to C handler)
    mov rdi, rsp

    // Ensure 16-byte stack alignment
    // We pushed 20 * 8 = 160 bytes. Assuming stack base was aligned,
    // we are already 16-byte aligned.

    call syscall_handler

    // Restore general-purpose registers
    pop r15
    pop r14
    pop r13
    pop r12
    pop r11
    pop r10
    pop r9
    pop r8
    pop rbp
    pop rdi
    pop rsi
    pop rdx
    pop rcx
    pop rbx
    pop rax

    // At this point the stack contains: RIP, CS, RFLAGS, RSP, SS
    pop rcx      // rcx = saved RIP
    add rsp, 8   // discard CS
    pop r11      // r11 = saved RFLAGS
    pop rsp      // rsp = saved user RSP (changes stack pointer entirely!)

    swapgs
    sysretq
