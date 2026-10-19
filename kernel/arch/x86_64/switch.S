.global arch_context_switch
.type arch_context_switch, @function

// void arch_context_switch(uint64_t* old_rsp, uint64_t new_rsp, uint64_t cr3)
// rdi = uint64_t* old_rsp
// rsi = uint64_t new_rsp
// rdx = uint64_t cr3
arch_context_switch:
    // Save RFLAGS so that IF state is preserved per-thread
    pushfq
    
    // Save callee-saved registers according to System V AMD64 ABI
    push %rbp
    push %rbx
    push %r12
    push %r13
    push %r14
    push %r15

    // Save current stack pointer to the location pointed to by old_rsp
    mov %rsp, (%rdi)

    // If cr3 is provided (non-zero), check if we need to switch it
    test %rdx, %rdx
    jz .L_skip_cr3
    
    // Read current CR3 to compare, avoiding unnecessary TLB flushes
    mov %cr3, %rax
    cmp %rax, %rdx
    je .L_skip_cr3
    
    // Swap CR3 (address space switch)
    mov %rdx, %cr3

.L_skip_cr3:
    // Switch to the new thread's stack
    mov %rsi, %rsp

    // Restore callee-saved registers from the new thread's stack
    pop %r15
    pop %r14
    pop %r13
    pop %r12
    pop %rbx
    pop %rbp

    // Restore RFLAGS
    popfq

    // Return, which will pop the RIP saved by the caller (or our initial thread entry)
    ret

.global thread_start_stub
.type thread_start_stub, @function
// This stub is jumped to when a newly created thread is first switched to.
// By convention, we set r12 = entry_point, r13 = arg during thread_create.
thread_start_stub:
    // Ensure we handle deferred enqueueing of the previous thread!
    call thread_deferred_enqueue
    
    // Move arg to rdi (1st argument for System V AMD64 ABI)
    mov %r13, %rdi
    
    // Enable interrupts so the thread is preemptible
    sti
    
    // Call the thread entry point
    call *%r12
    
    // If the thread returns, gracefully exit it
    call thread_return_handler
    
    // thread_return_handler halts, but just in case:
    cli
.L_halt:
    hlt
    jmp .L_halt

.global thread_reap_and_halt
.type thread_reap_and_halt, @function
// void thread_reap_and_halt(thread_t* current, uint64_t graveyard_rsp)
// rdi = current thread pointer
// rsi = graveyard stack rsp
thread_reap_and_halt:
    // Mask interrupts to prevent switching back while reaping
    cli
    
    // Switch stack safely to the graveyard stack
    mov %rsi, %rsp
    
    // Release the DEAD previous thread safely from the graveyard stack while IF=0
    call thread_deferred_enqueue
    
    // Re-enable interrupts so the CPU isn't permanently deadlocked
    sti
    
.L_graveyard_halt:
    hlt
    jmp .L_graveyard_halt

.global thread_idle_and_enqueue
.type thread_idle_and_enqueue, @function
// void thread_idle_and_enqueue(uint64_t* old_rsp, uint64_t graveyard_rsp)
// rdi = old_rsp pointer
// rsi = graveyard_rsp
thread_idle_and_enqueue:
    pushfq
    push %rbp
    push %rbx
    push %r12
    push %r13
    push %r14
    push %r15

    // Save current stack pointer to old_rsp
    mov %rsp, (%rdi)

    // Switch stack safely to graveyard stack
    mov %rsi, %rsp

    // Now on graveyard stack! Call deferred enqueue to enqueue the thread on its target CPU
    call thread_deferred_enqueue

    // Enable interrupts so this CPU can receive timer ticks and IPIs
    sti

.L_idle_halt:
    hlt
    jmp .L_idle_halt



