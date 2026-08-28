#include "smp.h"
#include "../../../limine/limine.h"

__attribute__((used, section(".limine_reqs")))
volatile struct limine_smp_request smp_request = {
    .id = LIMINE_SMP_REQUEST,
    .revision = 0
};

extern void* pmm_alloc(void);

extern uint64_t hhdm_offset;
extern uint64_t lapic_addr;
extern void ap_trampoline(void); // Defined in assembly

uint64_t active_cpu_count = 0;

static volatile int print_lock = 0;

void lapic_write(uint32_t reg, uint32_t val) {
    volatile uint32_t* ptr = (volatile uint32_t*)(lapic_addr + hhdm_offset + reg);
    *ptr = val;
}

static uint32_t lapic_read(uint32_t reg) {
    volatile uint32_t* ptr = (volatile uint32_t*)(lapic_addr + hhdm_offset + reg);
    return *ptr;
}

void lapic_init_core(void) {
    lapic_write(0xF0, lapic_read(0xF0) | 0x100 | 0xFF); // Enable LAPIC, spurious vector 255
    lapic_write(0x80, 0); // Clear TPR
    lapic_write(0xB0, 0); // Send EOI
}

void lapic_send_ipi(uint32_t target_lapic_id, uint8_t vector) {
    // Write high ICR (Target LAPIC ID)
    lapic_write(0x310, target_lapic_id << 24);
    // Write low ICR (Vector + Fixed Delivery)
    lapic_write(0x300, vector);
}

static void acquire_print_lock(void) {
    while (__atomic_test_and_set(&print_lock, __ATOMIC_ACQUIRE)) {
        __asm__ volatile ("pause");
    }
}

static void release_print_lock(void) {
    __atomic_clear(&print_lock, __ATOMIC_RELEASE);
}

static inline void outb_smp(uint16_t port, uint8_t val) {
    __asm__ volatile ( "outb %0, %1" : : "a"(val), "Nd"(port) );
}

static void print_smp(const char* str) {
    while (*str) {
        outb_smp(0x3f8, *str++);
    }
}

void print_hex(uint64_t val) {
    const char* hex = "0123456789ABCDEF";
    char buf[17];
    buf[16] = '\0';
    for (int i = 15; i >= 0; i--) {
        buf[i] = hex[val & 0xF];
        val >>= 4;
    }
    print_smp("0x");
    print_smp(buf);
    print_smp("\n");
}

void kernel_print(const char* str) {
    acquire_print_lock();
    print_smp(str);
    release_print_lock();
}

void smp_init(void) {
    extern void paging_init(void);
    paging_init();

    if (!smp_request.response) {
        acquire_print_lock();
        print_smp("NO SMP RESPONSE\n");
        release_print_lock();
        return;
    }

    lapic_init_core(); // BSP lapic init

    uint64_t cpu_count = smp_request.response->cpu_count;
    active_cpu_count = cpu_count;
    
    acquire_print_lock();
    print_smp("SMP CPU COUNT: ");
    print_hex(cpu_count);
    release_print_lock();

    struct limine_smp_info **cpus = smp_request.response->cpus;

    for (uint64_t i = 0; i < cpu_count; i++) {
        struct limine_smp_info *cpu = cpus[i];

        if (cpu->lapic_id == smp_request.response->bsp_lapic_id) {
            acquire_print_lock();
            print_smp("BSP LAPIC ID: ");
            print_hex(cpu->lapic_id);
            release_print_lock();
            
            // Setup CPU local data for BSP
            uint64_t phys_cld = (uint64_t)pmm_alloc();
            struct cpu_local_data* cld = (struct cpu_local_data*)(phys_cld + hhdm_offset);
            cld->cpu_id = cpu->processor_id;
            cld->lapic_id = cpu->lapic_id;
            cld->numa_node_id = 0; // Phase 34: UMA / Node 0 fallback
            
            uint64_t cld_addr = (uint64_t)cld;
            uint32_t lo = (uint32_t)cld_addr;
            uint32_t hi = (uint32_t)(cld_addr >> 32);
            __asm__ volatile ("wrmsr" : : "c"(0xC0000101), "a"(lo), "d"(hi)); // GS.Base
            __asm__ volatile ("wrmsr" : : "c"(0xC0000102), "a"(lo), "d"(hi)); // KernelGSBase

            extern void syscall_init_cpu(void);
            syscall_init_cpu();

            continue;
        }

        acquire_print_lock();
        print_smp("WAKING UP AP LAPIC ID: ");
        print_hex(cpu->lapic_id);
        release_print_lock();
        
        // Allocate 1 page for stack
        uint64_t phys_stack = (uint64_t)pmm_alloc();
        uint64_t stack_top = phys_stack + hhdm_offset + 4096;
        
        // Allocate per-cpu data
        uint64_t phys_cld = (uint64_t)pmm_alloc();
        struct cpu_local_data* cld = (struct cpu_local_data*)(phys_cld + hhdm_offset);
        cld->cpu_id = cpu->processor_id;
        cld->lapic_id = cpu->lapic_id;
        cld->stack_top = stack_top;
        cld->numa_node_id = 0; // Phase 34: UMA / Node 0 fallback

        cpu->extra_argument = (uint64_t)cld;
        
        __asm__ volatile ("mfence" ::: "memory");

        cpu->goto_address = (void (*)(struct limine_smp_info *))ap_trampoline;
    }

    acquire_print_lock();
    print_smp("CAELUM SMP INIT SUCCESS\n");
    release_print_lock();
    
    extern void tlb_test_bsp(void);
    tlb_test_bsp();
}

void ap_main(struct cpu_local_data* cld) {
    lapic_init_core(); // AP lapic init
    
    acquire_print_lock();
    print_smp("AP STARTED, LAPIC ID: ");
    print_hex(cld->lapic_id);
    release_print_lock();

    extern void syscall_init_cpu(void);
    syscall_init_cpu();

    if (cld->lapic_id == 2) {
        extern uint8_t idt_table[];
        uint64_t* ptr = (uint64_t*)&idt_table[253 * 16];
        acquire_print_lock();
        print_smp("AP 2 IDT:");
        print_hex(ptr[0]);
        print_smp(",");
        print_hex(ptr[1]);
        print_smp("\n");
        release_print_lock();
    }

    // Enable interrupts on the AP so it can receive IPIs!
    __asm__ volatile ("sti");

    if (cld->lapic_id == 1) {
        extern void tlb_test_ap(void);
        tlb_test_ap();
    }

    while (1) {
        __asm__ volatile ("sti; hlt");
    }
}

uint32_t smp_get_current_node(void) {
    uint32_t lo, hi;
    __asm__ volatile ("rdmsr" : "=a"(lo), "=d"(hi) : "c"(0xC0000101)); // MSR_GS_BASE
    uint64_t gs_base = ((uint64_t)hi << 32) | lo;
    if (!gs_base) return 0;
    
    struct cpu_local_data* cld = (struct cpu_local_data*)gs_base;
    return cld->numa_node_id;
}
