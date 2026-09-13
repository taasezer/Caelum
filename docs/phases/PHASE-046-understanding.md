# Phase 46: Preemption - Understanding

## 1. Scope
Phase 46 introduces actual scheduler-driven preemption to Caelum.
As dictated by `PHASES.md` and Phase 45's contract:
- We will implement **timer-driven preemption** and **voluntary yield**.
- We will respect explicitly defined **critical sections** (interrupt-disabled regions and spinlocks).
- We will **NOT** implement Phase 47 Scheduling Classes (no proportional fair-share, virtual runtime, priorities, or real-time queues).
- The "scheduler" here is the minimal correct mechanism required to validate preemption safety (e.g., a simple round-robin FIFO run queue).

## 2. Current Execution Model
Caelum is currently **non-preemptible**.
- Threads run linearly from entry to `SYS_EXIT`.
- `SYS_YIELD` is a stub.
- No timer interrupts trigger context switches.
- `cpu_local_data` tracks `current_thread`, but there is no list of runnable threads.

## 3. Preemption Timer Source
The **Local APIC (LAPIC) Timer** will be the preemption source.
- It is currently initialized per-CPU in `smp.c` (`lapic_init_core`), but set to vector 32 with a maximum initial count (`0xFFFFFFFF`), which rarely fires.
- The `isr32` handler in `idt.S` simply sends an EOI and returns (`iretq`) without saving registers or calling C code.
- We will modify `isr32` to perform a full system-V ABI interrupt save, call `timer_interrupt_handler()`, and if preemption is triggered, branch to `arch_context_switch`.

## 4. Scheduler Invocation Points
- **Timer Interrupt (`isr32`):** Preempts the current thread if safety conditions allow.
- **`SYS_YIELD`:** Voluntarily invokes the scheduler.
- **`SYS_EXIT`:** Voluntarily terminates and invokes the scheduler.

## 5. Thread State Transitions & Minimal Run Queue
We will maintain a global (or per-CPU, though a simple global locked list is easiest for Phase 46) linked list of `RUNNABLE` threads.
- **Yield:** Transition `RUNNING -> RUNNABLE`, enqueue self, pick next.
- **Timer:** Same as yield.
- **Exit:** Transition `RUNNING -> DEAD`, don't enqueue, pick next.

## 6. Critical-Section Constraints (Preempt Disable)
A thread MUST NOT be preempted if:
- It holds a spinlock (which in Caelum disables interrupts via `spinlock_acquire_irqsave`).
- It is in a nested interrupt handler.
Because Caelum's spinlocks disable local IRQs via `cli`, the timer interrupt simply *will not fire* while the lock is held. When `sti` happens, the pending interrupt fires. Thus, the IRQ state acts as our preemption-disable depth natively for Phase 46.

## 7. Context Switch & SMP Implications
- `arch_context_switch` perfectly preserves callee-saved registers. We must bridge the interrupt frame (which saves *all* registers) with the context switch (which expects a C ABI call).
- We must ensure a thread is marked `RUNNABLE` and enqueued *before* switching away, but we must use a lock to ensure no other CPU picks it up until its `arch_context_switch` finishes saving its state!
This is the classic SMP single-run invariant. The global run queue lock must be released *after* context switch, or the thread must be enqueued *after* switching. 

## 8. Failure Modes & Security
- Stale `CR3` or `TSS.RSP0` could crash the system on the next Ring 3 transition.
- Corrupting FPU state during preemption.
- Reaping the active stack (already prevented by the graveyard stack architecture).

We will proceed with implementation and adversarial validation.
