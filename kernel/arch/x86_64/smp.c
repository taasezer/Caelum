#include "smp.h"
#include "../../../limine/limine.h"
#include "../../include/slab.h"

_Static_assert(
    sizeof(struct cpu_local_data) <= KMALLOC_MAX_SIZE,
    "cpu_local_data exceeds kmalloc maximum allocation size"
);

__attribute__((used, section(".limine_reqs")))
volatile struct limine_smp_request smp_request = {
    .id = LIMINE_SMP_REQUEST,
    .revision = 0
};

extern void* pmm_alloc(void);
extern void* kmalloc(unsigned long size);

extern uint64_t hhdm_offset;
extern uint64_t lapic_addr;
extern void ap_trampoline(void); // Defined in assembly

uint64_t active_cpu_count = 0;

static volatile int print_lock = 0;

void lapic_write(uint32_t reg, uint32_t val) {
    volatile uint32_t* ptr = (volatile uint32_t*)(lapic_addr + hhdm_offset + reg);
    *ptr = val;
}
static void gdt_init_cpu(struct cpu_local_data* cld) {
    // Zero out TSS
    uint8_t* tss_ptr = (uint8_t*)&cld->tss;
    for (int i = 0; i < sizeof(struct tss); i++) tss_ptr[i] = 0;
    
    // Set RSP0
    cld->tss.rsp0 = cld->stack_top;
    
    // Default IOPB offset to end of TSS
    cld->tss.iopb_offset = sizeof(struct tss);
    
    // GDT Entries
    cld->gdt[0] = 0;
    cld->gdt[1] = 0x00209A0000000000; // KCode
    cld->gdt[2] = 0x0000920000000000; // KData
    cld->gdt[3] = 0x0000F20000000000; // UData
    cld->gdt[4] = 0x0020FA0000000000; // UCode
    
    uint64_t tss_base = (uint64_t)&cld->tss;
    cld->gdt[5] = (103ULL) | ((tss_base & 0xFFFFFFULL) << 16) | (0x89ULL << 40) | (((tss_base >> 24) & 0xFFULL) << 56);
    cld->gdt[6] = (tss_base >> 32);
    
    struct gdt_ptr ptr;
    ptr.limit = sizeof(cld->gdt) - 1;
    ptr.base = (uint64_t)&cld->gdt;
    
    uint64_t cld_addr = (uint64_t)cld;
    uint32_t gs_lo = (uint32_t)cld_addr;
    uint32_t gs_hi = (uint32_t)(cld_addr >> 32);
    
    __asm__ volatile ("lgdt %0" : : "m"(ptr));
    __asm__ volatile (
        "mov $0x10, %%ax\n"
        "mov %%ax, %%ds\n"
        "mov %%ax, %%es\n"
        "mov %%ax, %%fs\n"
        "mov %%ax, %%ss\n"
        
        "push $0x08\n"
        "lea 1f(%%rip), %%rax\n"
        "push %%rax\n"
        "lretq\n"
        "1:\n"
        
        "mov $0x28, %%ax\n"
        "ltr %%ax\n"
        : : : "rax", "memory"
    );
    
    // Re-establish GS base after segment reload (loading GS clears shadow)
    __asm__ volatile ("wrmsr" : : "c"(0xC0000101), "a"(gs_lo), "d"(gs_hi)); // GS.Base
    __asm__ volatile ("wrmsr" : : "c"(0xC0000102), "a"(gs_lo), "d"(gs_hi)); // KernelGSBase
}
static uint32_t lapic_read(uint32_t reg) {
    volatile uint32_t* ptr = (volatile uint32_t*)(lapic_addr + hhdm_offset + reg);
    return *ptr;
}

void lapic_init_core(void) {
    lapic_write(0xF0, lapic_read(0xF0) | 0x100 | 0xFF); // Enable LAPIC, spurious vector 255
    lapic_write(0x80, 0); // Clear TPR
    lapic_write(0xB0, 0); // Send EOI

    lapic_write(0x320, 32 | 0x20000); // Vector 32, Periodic
    lapic_write(0x380, 200000); // Initial count
}

void lapic_send_eoi(void) {
    lapic_write(0xB0, 0);
}

void lapic_send_ipi(uint32_t target_lapic_id, uint8_t vector) {
    // Write high ICR (Target LAPIC ID)
    lapic_write(0x310, target_lapic_id << 24);
    // Write low ICR (Vector + Fixed Delivery)
    lapic_write(0x300, vector);
}

static uint64_t print_lock_flags = 0;

static void acquire_print_lock(void) {
    uint64_t flags;
    __asm__ volatile(
        "pushfq\n"
        "popq %0\n"
        "cli\n"
        : "=r" (flags)
        :: "memory"
    );
    while (__atomic_test_and_set(&print_lock, __ATOMIC_ACQUIRE)) {
        __asm__ volatile ("pause");
    }
    print_lock_flags = flags;
}

static void release_print_lock(void) {
    uint64_t flags = print_lock_flags;
    __atomic_clear(&print_lock, __ATOMIC_RELEASE);
    __asm__ volatile(
        "pushq %0\n"
        "popfq\n"
        :: "r" (flags)
        : "memory", "cc"
    );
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
            
            // Setup CPU local data for BSP (struct exceeds 4K with graveyard_stack+GDT+TSS)
            struct cpu_local_data* cld = (struct cpu_local_data*)kmalloc(sizeof(struct cpu_local_data));
            if (!cld) {
                acquire_print_lock();
                print_smp("PANIC: Failed to allocate cpu_local_data for BSP\n");
                release_print_lock();
                while(1) __asm__ volatile ("cli; hlt");
            }
            cld->cpu_id = cpu->processor_id;
            cld->lapic_id = cpu->lapic_id;
            extern uint32_t numa_get_node_for_lapic(uint32_t lapic_id);
            extern void numa_register_cpu(uint32_t cpu_id, uint32_t node_id);
            cld->numa_node_id = numa_get_node_for_lapic(cpu->lapic_id);
            numa_register_cpu(cld->cpu_id, cld->numa_node_id);
            
            // Allocate dedicated graveyard stack page
            uint64_t phys_graveyard = (uint64_t)pmm_alloc();
            if (!phys_graveyard) {
                acquire_print_lock();
                print_smp("PANIC: Failed to allocate graveyard stack for BSP\n");
                release_print_lock();
                while(1) __asm__ volatile ("cli; hlt");
            }
            cld->graveyard_stack_top = phys_graveyard + hhdm_offset + 4096;
            
            // BSP uses the Limine-provided boot stack. Capture it for TSS RSP0.
            uint64_t bsp_rsp;
            __asm__ volatile ("mov %%rsp, %0" : "=r"(bsp_rsp));
            cld->stack_top = (bsp_rsp + 4095) & ~4095ULL; // Align up to page boundary
            
            uint64_t cld_addr = (uint64_t)cld;
            uint32_t lo = (uint32_t)cld_addr;
            uint32_t hi = (uint32_t)(cld_addr >> 32);
            __asm__ volatile ("wrmsr" : : "c"(0xC0000101), "a"(lo), "d"(hi)); // GS.Base
            __asm__ volatile ("wrmsr" : : "c"(0xC0000102), "a"(lo), "d"(hi)); // KernelGSBase

            gdt_init_cpu(cld);

            extern void syscall_init_cpu(void);
            syscall_init_cpu();

            // Phase 48: Register BSP as scheduler-ready
            extern void scheduler_register_cpu(struct cpu_local_data* cld);
            scheduler_register_cpu(cld);

            continue;
        }

        acquire_print_lock();
        print_smp("WAKING UP AP LAPIC ID: ");
        print_hex(cpu->lapic_id);
        release_print_lock();
        
        // Allocate 1 page for stack
        uint64_t phys_stack = (uint64_t)pmm_alloc();
        if (!phys_stack) {
            acquire_print_lock();
            print_smp("PANIC: Failed to allocate stack for AP\n");
            release_print_lock();
            while(1) __asm__ volatile ("cli; hlt");
        }
        uint64_t stack_top = phys_stack + hhdm_offset + 4096;
        
        // Allocate per-cpu data
        struct cpu_local_data* cld = (struct cpu_local_data*)kmalloc(sizeof(struct cpu_local_data));
        if (!cld) {
            acquire_print_lock();
            print_smp("PANIC: Failed to allocate cpu_local_data for AP\n");
            release_print_lock();
            while(1) __asm__ volatile ("cli; hlt");
        }
        
        // Allocate dedicated graveyard stack page
        uint64_t phys_graveyard = (uint64_t)pmm_alloc();
        if (!phys_graveyard) {
            acquire_print_lock();
            print_smp("PANIC: Failed to allocate graveyard stack for AP\n");
            release_print_lock();
            while(1) __asm__ volatile ("cli; hlt");
        }
        
        cld->cpu_id = cpu->processor_id;
        cld->lapic_id = cpu->lapic_id;
        cld->stack_top = stack_top;
        extern uint32_t numa_get_node_for_lapic(uint32_t lapic_id);
        extern void numa_register_cpu(uint32_t cpu_id, uint32_t node_id);
        cld->numa_node_id = numa_get_node_for_lapic(cpu->lapic_id);
        numa_register_cpu(cld->cpu_id, cld->numa_node_id);
        cld->graveyard_stack_top = phys_graveyard + hhdm_offset + 4096;

        cpu->extra_argument = (uint64_t)cld;
        
        __asm__ volatile ("mfence" ::: "memory");

        cpu->goto_address = (void (*)(struct limine_smp_info *))ap_trampoline;
    }

    while (__atomic_load_n(&online_cpu_count, __ATOMIC_ACQUIRE) < cpu_count) {
        __asm__ volatile ("pause");
    }

    acquire_print_lock();
    print_smp("CAELUM SMP INIT SUCCESS\n");
    release_print_lock();
    kernel_print("CAELUM BOOT STAGE SUCCESS\n");
    for (;;) {
        __asm__ volatile("sti; hlt");
    }
}

void ap_main(struct cpu_local_data* cld) {
    lapic_init_core(); // AP lapic init
    
    acquire_print_lock();
    print_smp("AP STARTED, LAPIC ID: ");
    print_hex(cld->lapic_id);
    release_print_lock();
    
    gdt_init_cpu(cld);

    extern void load_idt(void);
    load_idt();

    extern void syscall_init_cpu(void);
    syscall_init_cpu();

    // Phase 48: Register AP as scheduler-ready
    extern void scheduler_register_cpu(struct cpu_local_data* cld);
    scheduler_register_cpu(cld);

    // Enable interrupts on the AP so it can receive IPIs and timer ticks!
    __asm__ volatile ("sti");

    // Phase 48: AP enters scheduler idle loop
    // Timer ticks and reschedule IPIs will invoke scheduler_yield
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
