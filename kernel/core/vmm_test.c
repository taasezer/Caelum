#include "../include/vmm.h"
#include "../include/pmm.h"
#include "../include/paging.h"
#include "../include/process.h"
#include "../include/thread.h"

extern void kernel_print(const char* str);
extern void print_hex(uint64_t val);

extern uint64_t test_fault_recovery_rip;
extern int64_t test_fault_actual_error;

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

static int trigger_write_fault(uint64_t addr) {
    int res = 0;
    test_fault_actual_error = 0;
    __asm__ volatile (
        "mov $1f, %%rax \n"
        "mov %%rax, test_fault_recovery_rip(%%rip) \n"
        "movq %1, %%rax \n"
        "movq $0x12345678, (%%rax) \n"
        "1: \n"
        "mov test_fault_actual_error(%%rip), %%rax \n"
        "mov %%eax, %0 \n"
        : "=r"(res)
        : "r"(addr)
        : "rax", "memory"
    );
    test_fault_recovery_rip = 0;
    return res;
}

void vmo_test_run(void) {
    kernel_print("[AUDIT] Starting Phase 38 Page Fault Audit...\n");
    
    process_t* proc = process_create(NULL);
    assert_condition(proc != NULL, "process_create failed");
    assert_condition(proc->space != NULL, "process has no vm_space");
    
    thread_t* test_thread = thread_create(proc, false, NULL, NULL);
    assert_condition(test_thread != NULL, "thread_create failed");
    
    uint32_t lo, hi;
    __asm__ volatile ("rdmsr" : "=a"(lo), "=d"(hi) : "c"(0xC0000101));
    uint64_t gs_base = ((uint64_t)hi << 32) | lo;
    thread_t** current_thread_ptr = (thread_t**)(gs_base + 16);
    thread_t* saved_thread = *current_thread_ptr;
    *current_thread_ptr = test_thread;
    
    uint64_t saved_cr3;
    __asm__ volatile ("mov %%cr3, %0" : "=r"(saved_cr3));
    __asm__ volatile ("mov %0, %%cr3" : : "r"(proc->pml4_phys));
    
    vm_space_t* space = proc->space;
    
    // 1. Valid Anonymous Mapping (Lazy Allocation & Real Page Fault)
    vmo_t* anon_vmo = vmo_create_anon(4096);
    int res = vmm_map(space, 0x100000, 4096, VM_PROT_READ | VM_PROT_WRITE | VM_PROT_USER, anon_vmo, 0);
    assert_condition(res == 0, "vmm_map anon failed");
    
    // Verify zero initialization and hardware non-presence
    assert_condition(anon_vmo->frames[0] == 0, "Anon VMO frame should be 0");
    assert_condition(paging_get_phys(space->pml4_phys, 0x100000) == 0, "Hardware PTE should be empty");
    
    // Trigger real CPU fault
    res = trigger_write_fault(0x100000);
    assert_condition(res == 0, "Hardware demand-page fault failed to return 0 (success)");
    
    volatile uint64_t* ptr = (uint64_t*)0x100000;
    assert_condition(*ptr == 0x12345678, "Write to lazy page failed to read back");
    uint64_t phys1 = paging_get_phys(space->pml4_phys, 0x100000);
    assert_condition(phys1 != 0, "Hardware PTE should now be mapped");
    assert_condition(anon_vmo->frames[0] == phys1, "VMO frame should match hardware mapping");

    // 2. Guard Page Fault
    vmo_t* guard_vmo = vmo_create_anon(4096);
    res = vmm_map(space, 0x200000, 4096, VM_PROT_NONE, guard_vmo, 0);
    
    res = trigger_write_fault(0x200000);
    assert_condition(res == -2, "Guard page did not produce correct hardware error code (-2)");

    // 3. Unmapped Address Fault
    res = trigger_write_fault(0x300000);
    assert_condition(res == -6, "Unmapped address did not produce correct hardware error code (-6)");

    // 4. Protection Fault (Write to Read-Only VMA)
    vmo_t* ro_vmo = vmo_create_anon(4096);
    res = vmm_map(space, 0x400000, 4096, VM_PROT_READ, ro_vmo, 0);
    
    // Read from RO page (triggers demand paging of zero page)
    res = trigger_read_fault(0x400000);
    assert_condition(res == 0, "Read fault on RO page failed");
    
    // Write to RO page (triggers protection fault)
    res = trigger_write_fault(0x400000);
    assert_condition(res == -3, "Read-only page did not reject hardware write (-3)");

    // 5. COW Fault
    vmo_t* cow_parent = vmo_create_anon(4096);
    res = vmm_map(space, 0x500000, 4096, VM_PROT_READ | VM_PROT_WRITE, cow_parent, 0);
    
    trigger_write_fault(0x500000); // Allocate parent frame
    uint64_t parent_phys = paging_get_phys(space->pml4_phys, 0x500000);
    
    vmo_t* cow_child = vmo_clone(cow_parent);
    res = vmm_map(space, 0x600000, 4096, VM_PROT_READ | VM_PROT_WRITE, cow_child, 0);
    
    // Read from child
    res = trigger_read_fault(0x600000);
    assert_condition(res == 0, "COW read fault failed");
    
    volatile uint64_t* cow_child_ptr = (uint64_t*)0x600000;
    volatile uint64_t* cow_parent_ptr = (uint64_t*)0x500000;
    assert_condition(*cow_child_ptr == 0x12345678, "COW read should see parent data");
    assert_condition(paging_get_phys(space->pml4_phys, 0x600000) == parent_phys, "COW read should map parent frame");
    
    // Write to child
    res = trigger_write_fault(0x600000);
    assert_condition(res == 0, "COW write fault failed to resolve");
    
    assert_condition(*cow_child_ptr == 0x12345678, "COW write should succeed");
    
    uint64_t child_phys = paging_get_phys(space->pml4_phys, 0x600000);
    assert_condition(child_phys != parent_phys, "COW write should allocate a new frame");
    assert_condition(cow_child->frames[0] == child_phys, "COW child should track its new frame");
    
    // Restore state
    __asm__ volatile ("mov %0, %%cr3" : : "r"(saved_cr3));
    *current_thread_ptr = saved_thread;
    
    kernel_print("PHASE 38 AUDIT SUCCESS\n");
}
