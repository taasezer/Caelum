#include "../include/tlb.h"
#include "../arch/x86_64/smp.h"
#include "../include/paging.h"
#include "../include/sync/spinlock.h"

// We use vector 253 for TLB shootdown IPI
#define TLB_IPI_VECTOR 253

extern uint64_t active_cpu_count;
extern void lapic_send_ipi(uint32_t target_lapic_id, uint8_t vector);
extern void isr253(void); // Assembly stub for TLB IPI

static spinlock_t tlb_lock = {0};
static volatile uint64_t tlb_ack_count = 0;
static volatile uint64_t tlb_target_pml4 = 0;
static volatile uint64_t tlb_target_vaddr = 0;
static volatile size_t tlb_target_size = 0;

void tlb_invalidate_local(uint64_t vaddr) {
    __asm__ volatile("invlpg (%0)" :: "r"(vaddr) : "memory");
}

void tlb_invalidate_all_local(void) {
    uint64_t cr3;
    __asm__ volatile("mov %%cr3, %0" : "=r"(cr3));
    __asm__ volatile("mov %0, %%cr3" :: "r"(cr3) : "memory");
}

void tlb_invalidate_range_local(uint64_t vaddr, size_t size) {
    // If the range is extremely large, it's faster to flush everything
    if (size > 1024 * 4096) {
        tlb_invalidate_all_local();
        return;
    }
    for (size_t offset = 0; offset < size; offset += 4096) {
        tlb_invalidate_local(vaddr + offset);
    }
}

// C handler called by the assembly stub for Vector 253
void tlb_shootdown_handler(void) {
    uint64_t current_cr3;
    __asm__ volatile("mov %%cr3, %0" : "=r"(current_cr3));
    
    // Check if we need to flush (kernel space or matching user space)
    if (tlb_target_pml4 == 0 || current_cr3 == tlb_target_pml4) {
        if (tlb_target_size == 0) {
            tlb_invalidate_all_local();
        } else {
            tlb_invalidate_range_local(tlb_target_vaddr, tlb_target_size);
        }
    }
    
    // Atomically acknowledge
    __atomic_fetch_sub(&tlb_ack_count, 1, __ATOMIC_SEQ_CST);
    
    // End of Interrupt
    extern void lapic_write(uint32_t reg, uint32_t val);
    lapic_write(0xB0, 0);
}

void tlb_shootdown(vm_space_t* space, uint64_t vaddr, size_t size) {
    // Optimization: If we are the only active CPU, just do it locally
    if (active_cpu_count <= 1) {
        if (size == 0) tlb_invalidate_all_local();
        else tlb_invalidate_range_local(vaddr, size);
        return;
    }
    
    // Save caller's original interrupt state and disable interrupts
    uint64_t flags = spinlock_irq_save();

    // While waiting for tlb_lock, raise Local APIC TPR to 0xE0 to block
    // lower-priority interrupts (timer 32, reschedule 34, device IRQs < 224),
    // and enable interrupts so incoming Vector 253 (priority class 15) can be
    // serviced if another CPU is currently holding tlb_lock and waiting for our ACK.
    uint32_t old_tpr = lapic_read(0x80);
    lapic_write(0x80, 0xE0);
    __asm__ volatile("sti");

    spinlock_acquire(&tlb_lock);
    
    // Lock acquired: restore interrupts to disabled and restore previous TPR
    __asm__ volatile("cli");
    lapic_write(0x80, old_tpr);
    
    tlb_target_pml4 = space ? space->pml4_phys : 0;
    tlb_target_vaddr = vaddr;
    tlb_target_size = size;
    
    // We expect acks from all OTHER CPUs
    tlb_ack_count = active_cpu_count - 1;
    
    // Ensure all state is visible before sending IPI
    __asm__ volatile("mfence" ::: "memory");
    
    // Broadcast IPI to all excluding self (Destination Shorthand = 3)
    // 0x300 = ICR Low
    extern uint64_t lapic_addr;
    extern uint64_t hhdm_offset;
    volatile uint32_t* icr_low = (volatile uint32_t*)(lapic_addr + hhdm_offset + 0x300);
    *icr_low = TLB_IPI_VECTOR | (3 << 18) | 0x4000;
    
    // Perform local flush concurrently while waiting
    if (size == 0) tlb_invalidate_all_local();
    else tlb_invalidate_range_local(vaddr, size);
    
    // Wait for all other CPUs to process the IPI
    while (__atomic_load_n(&tlb_ack_count, __ATOMIC_ACQUIRE) > 0) {
        __asm__ volatile("pause" ::: "memory");
    }
    
    spinlock_release(&tlb_lock);
    spinlock_irq_restore(flags);
}

