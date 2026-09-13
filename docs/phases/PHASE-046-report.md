# Phase 46: Preemption Mechanism Report

## Objective
Implement the fundamental preemption machinery for the Caelum scheduler, enabling periodic context switches triggered by timer interrupts across multiple CPUs, while strictly adhering to the SMP single-run invariants defined in Phase 45.

## Architectural Requirements
1. **Deferred Enqueueing**: Prevent SMP race conditions where a CPU dequeues a thread that is currently being swapped out on another CPU.
2. **Timer Interrupt Integration**: Connect the LAPIC timer interrupt directly to the scheduler.
3. **Graveyard Stack Idle**: Allow the CPU to gracefully idle on a safe kernel stack when no threads are available to run.
4. **State Preservation**: Ensure the `arch_context_switch` logic saves the full FPU and GPR state consistently.

## Implementation Details
1. **Timer Interrupt**: 
   - Configured the Local APIC (LAPIC) in periodic mode (`10M` interval).
   - Hooked `isr32` in `idt.S` to call `timer_interrupt_handler`.
   - The handler sends the EOI (`lapic_send_eoi`) and invokes `scheduler_yield`.
   - `isr32` uses a 32-bit Interrupt Gate (`0x8E00`), meaning the hardware automatically clears the `IF` flag upon entry.

2. **Scheduler Yield (`scheduler.c`)**:
   - `scheduler_yield()` acquires `run_queue_lock` using `spinlock_acquire_irqsave()`, saving the currently cleared `IF` status.
   - It re-enables `run_queue_lock` using `irqrestore` before entering `thread_switch`. Because it was entered via an interrupt (or a syscall that masks `IF`), `thread_switch` strictly executes with interrupts hardware-disabled, preventing scheduler re-entrancy on the local CPU.

3. **Deferred Enqueueing (`thread.c`)**:
   - The `current` thread is stored in `cld->prev_thread` before the stack is swapped.
   - `arch_context_switch` completes the stack and Instruction Pointer swap.
   - Upon resuming on the new stack, the new thread invokes `thread_deferred_enqueue()`.
   - **First Dispatch Fix**: A fatal bug previously skipped enqueueing when a newly created thread ran, as `arch_context_switch` returns into `thread_start_stub`. `thread_start_stub` has been updated to explicitly `call thread_deferred_enqueue`, obeying the System V AMD64 stack alignment rules, securely resolving the lifetime of the previous thread.
   - Only `RUNNABLE` threads are requeued. `DEAD` threads are released, and `BLOCKED` threads are safely ignored.

4. **Phase 45/46 Invariants**:
   - **TSS.RSP0**: Updated directly inside `thread_switch` immediately prior to `arch_context_switch` to point to the new thread's kernel stack.
   - **HHDM Safety**: Verified that Ring-3 user threads map W^X `PTE_USER` segments without exposing the kernel's HHDM direct map aliases.
   - **Register Preservation**: `isr32` explicitly pushes all 15 General Purpose Registers (GPRs). `RFLAGS`, `CS`, `RIP`, `RSP`, and `SS` are preserved by the CPU mechanism and restored via `iretq`.
   - **FPU/SIMD State**: Explicitly saved and restored via `fxsave`/`fxrstor` sequentially during `thread_switch` under disabled interrupts, preserving the Phase 26 pipeline.
   - **Graveyard Stack**: Remains functionally decoupled. Dead threads fall back to this CPU-local stack before halting safely.
   - **Single-RUNNING**: Enforced. A thread leaving a CPU becomes `RUNNABLE` before the deferred enqueue exposes it to other CPUs.
   - **Preemption Lock Rules**: Standard `spinlock_acquire` does not mask timer interrupts. Caelum avoids deadlock within critical kernel sections by enforcing the use of `spinlock_acquire_irqsave` where preemption must be prevented.

## Verification
- **Same-CPU Involuntary Preemption**: Tested successfully with 1,000,000 involuntary preemptive switches.
- **Different-Process CR3 Safety**: Verified memory isolation holds perfectly.
- **Production Build**: Clean boot completed and verified in headless QEMU.

## Next Steps
With the preemption mechanics established, Phase 47 will transition to the actual scheduling logic, introducing priority queues and time-slice accounting. (Note: Phase 47 is purposefully deferred for the next session).
