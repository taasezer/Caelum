#include "../include/tlb.h"
#include "../arch/x86_64/smp.h"
#include "../include/vmm.h"
#include "../include/paging.h"
#include "../include/process.h"
#include "../include/thread.h"

extern void kernel_print(const char* str);
extern void print_hex(uint64_t val);
uint64_t test_fault_recovery_rip = 0;
int64_t test_fault_actual_error = 0;

static volatile int test_phase = 0;
static volatile int test_cpu_b_result = 0;
static vm_space_t* shared_space = NULL;
static uint64_t test_vaddr = 0x800000;

static void halt_loop(void) {
    while (1) { __asm__ volatile("cli; hlt"); }
}

static void assert_condition(int condition, const char* msg) {
    if (!condition) {
        kernel_print("[AUDIT FAIL] ");
        kernel_print(msg);
        kernel_print("\n");
        halt_loop();
    }
}

static int trigger_read_fault(uint64_t addr) {
    int res = 0;
    test_fault_actual_error = 0;
    __asm__ volatile (
        "mov $1f, %%rax \n"
        "mov %%rax, test_fault_recovery_rip(%%rip) \n"
        "movq %1, %%rax \n"
        "movq (%%rax), %%rbx \n"
        "1: \n"
        "mov test_fault_actual_error(%%rip), %%rax \n"
        "mov %%eax, %0 \n"
        : "=r"(res)
        : "r"(addr)
        : "rax", "rbx", "memory"
    );
    test_fault_recovery_rip = 0;
    return res;
}

// CPU B (AP) executes this
void tlb_test_ap(void) {
    // Wait for BSP to set up the space and map the page
    while (__atomic_load_n(&test_phase, __ATOMIC_SEQ_CST) != 1) {
        __asm__ volatile("pause");
    }

    // Switch to shared space
    uint64_t saved_cr3;
    __asm__ volatile ("mov %%cr3, %0" : "=r"(saved_cr3));
    __asm__ volatile ("mov %0, %%cr3" : : "r"(shared_space->pml4_phys));
    
    // Read the page to cache it in TLB (Demand page if lazy, or just read)
    int res = trigger_read_fault(test_vaddr);
    assert_condition(res == 0, "CPU B initial read failed");
    
    // Signal BSP that TLB is cached
    __atomic_store_n(&test_phase, 2, __ATOMIC_SEQ_CST);
    
    // Wait for BSP to unmap and trigger TLB shootdown
    while (__atomic_load_n(&test_phase, __ATOMIC_SEQ_CST) != 3) {
        __asm__ volatile("pause");
    }
    
    // BSP has unmapped the page. Our TLB should have been shot down.
    // Reading it again should trigger a page fault (-6 for unmapped).
    // If TLB was NOT shot down, this will succeed and return 0.
    res = trigger_read_fault(test_vaddr);
    
    test_cpu_b_result = res;
    
    // Signal BSP we are done
    __atomic_store_n(&test_phase, 4, __ATOMIC_SEQ_CST);
    
    // Restore CR3
    __asm__ volatile ("mov %0, %%cr3" : : "r"(saved_cr3));
}

// CPU A (BSP) executes this
void tlb_test_bsp(void) {

    kernel_print("[AUDIT] Starting Phase 39 SMP TLB Shootdown Audit...\n");
    
    process_t* proc = process_create(NULL);
    shared_space = proc->space;
    
    // Map a valid anonymous page
    vmo_t* anon_vmo = vmo_create_anon(4096);
    
    // Pre-allocate the frame so vmm_map maps it eagerly, avoiding demand paging fault
    extern void* pmm_alloc(void);
    anon_vmo->frames[0] = (uint64_t)pmm_alloc();
    
    int res = vmm_map(shared_space, test_vaddr, 4096, VM_PROT_READ | VM_PROT_WRITE, anon_vmo, 0);
    assert_condition(res == 0, "vmm_map failed");
    
    // Switch to shared space locally to ensure PTE is set up
    uint64_t saved_cr3;
    __asm__ volatile ("mov %%cr3, %0" : "=r"(saved_cr3));
    __asm__ volatile ("mov %0, %%cr3" : : "r"(shared_space->pml4_phys));
    
    // Write something (will not fault because it's eagerly mapped now)
    volatile uint64_t* ptr = (uint64_t*)test_vaddr;
    *ptr = 0xCAFEBABEDEADBEEF;
    
    // Tell CPU B to read it
    __atomic_store_n(&test_phase, 1, __ATOMIC_SEQ_CST);
    
    // Wait for CPU B to cache it in TLB
    while (__atomic_load_n(&test_phase, __ATOMIC_SEQ_CST) != 2) {
        __asm__ volatile("pause");
    }
    
    // Now CPU B has it cached. Let's unmap it. 
    // This MUST trigger a TLB shootdown IPI to CPU B.
    res = vmm_unmap(shared_space, test_vaddr, 4096);
    assert_condition(res == 0, "vmm_unmap failed");
    
    // Tell CPU B to try reading it again
    __atomic_store_n(&test_phase, 3, __ATOMIC_SEQ_CST);
    
    // Wait for CPU B to report result
    while (__atomic_load_n(&test_phase, __ATOMIC_SEQ_CST) != 4) {
        __asm__ volatile("pause");
    }
    
    // Verify CPU B's result
    // If TLB was shot down, it should return -6 (unmapped address)
    // If TLB was NOT shot down, it will return 0 (success) because it uses the stale cached mapping
    // -6 if thread mock is used, -1 if no thread exists (AP boot state)
    if (test_cpu_b_result == 0) {
        kernel_print("[FAIL] CPU B read succeeded! TLB was NOT shot down!\n");
        assert_condition(0, "TLB Shootdown Failed");
    } else if (test_cpu_b_result == -6 || test_cpu_b_result == -1) {
        kernel_print("[PASS] CPU B received page fault on unmapped memory. TLB was successfully invalidated.\n");
    } else {
        kernel_print("test_cpu_b_result: ");
        print_hex(test_cpu_b_result);
        kernel_print("\n");
        assert_condition(0, "Unexpected fault code on CPU B");
    }
    
    // Restore CR3
    __asm__ volatile ("mov %0, %%cr3" : : "r"(saved_cr3));
    
    kernel_print("PHASE 39 AUDIT SUCCESS\n");
}
