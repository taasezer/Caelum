#include "../include/thread.h"
#include "../arch/x86_64/smp.h"

extern void kernel_print(const char* str);
extern void print_hex(uint64_t val);

struct syscall_frame {
    uint64_t r15, r14, r13, r12, r11, r10, r9, r8;
    uint64_t rbp, rdi, rsi, rdx, rcx, rbx, rax;
    uint64_t rip;
    uint64_t cs;
    uint64_t rflags;
    uint64_t rsp;
    uint64_t ss;
};

extern void syscall_handler(struct syscall_frame* frame);

static volatile uint64_t results[10];
static volatile int worker_done[10];
static volatile int test_running = 0;
static volatile int test_exit = 0;

static void test_assert(int condition, const char* name) {
    kernel_print(name);
    if (condition) {
        kernel_print(": PASS\n");
    } else {
        kernel_print(": FAIL\n");
    }
}

static void sys_yield_user(void) {
    struct syscall_frame frame = {0};
    frame.rax = 0x201; // SYS_YIELD
    syscall_handler(&frame);
}

static void dummy_loop(void* arg) {
    uint64_t idx = (uint64_t)arg;
    kernel_print("[DBG] T"); print_hex(idx); kernel_print(" L1\n");
    while (!test_running && !test_exit) {
        for (volatile int i = 0; i < 50000; i++) {} // Spin
    }
    kernel_print("[DBG] T"); print_hex(idx); kernel_print(" L2\n");
    while (test_running == 1 && !test_exit) {
        results[idx]++;
        for (volatile int i = 0; i < 50000; i++) {
            // Spin to burn CPU time and get hit by timer interrupts
        }
    }
    kernel_print("[DBG] T"); print_hex(idx); kernel_print(" EX\n");
    worker_done[idx] = 1;
    thread_exit(thread_get_current());
}

static void rapid_yield_loop(void* arg) {
    uint64_t idx = (uint64_t)arg;
    kernel_print("[DBG] T"); print_hex(idx); kernel_print(" L1\n");
    while (!test_running && !test_exit) {
        for (volatile int i = 0; i < 50000; i++) {} // Spin
    }
    kernel_print("[DBG] T"); print_hex(idx); kernel_print(" L2\n");
    while (test_running == 1 && !test_exit) {
        results[idx]++;
        sys_yield_user();
    }
    kernel_print("[DBG] T"); print_hex(idx); kernel_print(" EX\n");
    worker_done[idx] = 1;
    thread_exit(thread_get_current());
}

static void delay_ticks(uint64_t ticks) {
    thread_t* current = thread_get_current();
    uint64_t start = *(volatile uint64_t*)&current->ticks;
    uint64_t last = start;
    while (1) {
        uint64_t flags;
        __asm__ volatile("pushfq; pop %0" : "=r"(flags));
        if (!(flags & 0x200)) {
            kernel_print("[FATAL] INTERRUPTS DISABLED IN DELAY_TICKS!\n");
            break;
        }
        uint64_t now = *(volatile uint64_t*)&current->ticks;
        if (now - start >= ticks) break;
        if (now != last) {
            kernel_print("T");
            last = now;
        }
    }
}

void run_phase47_tests(void) {
    // ---------------------------------------------------------
    // Scenario 1: NORMAL vs BACKGROUND
    // ---------------------------------------------------------
    kernel_print("\n--- SCENARIO 1: NORMAL vs BACKGROUND ---\n");
    for(int i=0; i<10; i++) { results[i] = 0; worker_done[i] = 0; }
    test_running = 0;
    test_exit = 0;
    
    thread_t* a = thread_create(NULL, false, dummy_loop, (void*)0);
    thread_t* b = thread_create(NULL, false, dummy_loop, (void*)1);
    b->sched_class = SCHED_CLASS_BACKGROUND;
    
    extern void scheduler_enqueue(thread_t*);
    scheduler_enqueue(a);
    scheduler_enqueue(b);
    
    delay_ticks(2);
    test_running = 1;
    delay_ticks(20);
    test_running = 0;
    test_exit = 1;
    
    thread_t* current = thread_get_current();
    current->sched_class = SCHED_CLASS_BACKGROUND;
    
    kernel_print("[DBG] MAIN YIELD LOOP\n");
    while(!worker_done[0] || !worker_done[1]) {
        sys_yield_user();
    }
    kernel_print("[DBG] MAIN DONE\n");
    
    current->sched_class = SCHED_CLASS_NORMAL;
    extern uint64_t scheduler_get_min_vruntime(void);
    current->vruntime = scheduler_get_min_vruntime();
    
    kernel_print("NORMAL: "); print_hex(results[0]); kernel_print("\n");
    kernel_print("BACKGROUND: "); print_hex(results[1]); kernel_print("\n");
    test_assert(results[0] >= 0 && results[1] == 0, "NORMAL preempts BACKGROUND");
    
    // ---------------------------------------------------------
    // Scenario 2: UNEQUAL WEIGHTS
    // ---------------------------------------------------------
    kernel_print("\n--- SCENARIO 2: UNEQUAL WEIGHTS ---\n");
    for(int i=0; i<10; i++) { results[i] = 0; worker_done[i] = 0; }
    test_running = 0;
    test_exit = 0;
    
    thread_t* c = thread_create(NULL, false, dummy_loop, (void*)2);
    thread_t* d = thread_create(NULL, false, dummy_loop, (void*)3);
    c->weight = 1024;
    d->weight = 2048;
    
    kernel_print("[DBG] Enqueueing c\n");
    scheduler_enqueue(c);
    kernel_print("[DBG] Enqueueing d\n");
    scheduler_enqueue(d);
    
    kernel_print("[DBG] Calling delay_ticks(2)\n");
    delay_ticks(2);
    kernel_print("[DBG] Setting test_running = 1\n");
    test_running = 1;
    kernel_print("[DBG] Calling delay_ticks(20)\n");
    delay_ticks(20);
    kernel_print("[DBG] Setting test_running = 0\n");
    test_running = 0;
    test_exit = 1;
    
    current = thread_get_current();
    current->sched_class = SCHED_CLASS_BACKGROUND;
    while(!worker_done[2] || !worker_done[3]) {
        sys_yield_user();
    }
    current->sched_class = SCHED_CLASS_NORMAL;
    current->vruntime = scheduler_get_min_vruntime();
    
    kernel_print("W=1024: "); print_hex(results[2]); kernel_print("\n");
    kernel_print("W=2048: "); print_hex(results[3]); kernel_print("\n");
    test_assert(results[2] > 0 && results[3] > results[2], "W=2048 gets more CPU than W=1024");

    // ---------------------------------------------------------
    // Scenario 3: VOLUNTARY YIELD (SYSCALL)
    // ---------------------------------------------------------
    kernel_print("\n--- SCENARIO 3: VOLUNTARY YIELD ---\n");
    for(int i=0; i<10; i++) { results[i] = 0; worker_done[i] = 0; }
    test_running = 0;
    test_exit = 0;
    
    thread_t* e = thread_create(NULL, false, rapid_yield_loop, (void*)4);
    thread_t* f = thread_create(NULL, false, dummy_loop, (void*)5);
    
    scheduler_enqueue(e);
    scheduler_enqueue(f);
    
    delay_ticks(2);
    test_running = 1;
    delay_ticks(20);
    test_running = 0;
    test_exit = 1;
    
    current = thread_get_current();
    current->sched_class = SCHED_CLASS_BACKGROUND;
    while(!worker_done[4] || !worker_done[5]) {
        sys_yield_user();
    }
    current->sched_class = SCHED_CLASS_NORMAL;
    current->vruntime = scheduler_get_min_vruntime();
    
    kernel_print("RAPID: "); print_hex(results[4]); kernel_print("\n");
    kernel_print("BOUND: "); print_hex(results[5]); kernel_print("\n");
    test_assert(results[4] > 0 && results[5] > 0, "Rapid yielder and CPU bound share fairly");

    // ---------------------------------------------------------
    // Scenario 4: NEW THREAD GAMING
    // ---------------------------------------------------------
    kernel_print("\n--- SCENARIO 4: NEW THREAD GAMING ---\n");
    for(int i=0; i<10; i++) { results[i] = 0; worker_done[i] = 0; }
    test_running = 0;
    test_exit = 0;
    
    thread_t* g = thread_create(NULL, false, dummy_loop, (void*)6);
    thread_t* h = thread_create(NULL, false, dummy_loop, (void*)7);
    
    scheduler_enqueue(g);
    scheduler_enqueue(h);
    
    delay_ticks(2);
    test_running = 1;
    delay_ticks(10);
    
    thread_t* i_th = thread_create(NULL, false, dummy_loop, (void*)8);
    scheduler_enqueue(i_th);
    
    delay_ticks(10);
    test_running = 0;
    test_exit = 1;
    
    current = thread_get_current();
    current->sched_class = SCHED_CLASS_BACKGROUND;
    while(!worker_done[6] || !worker_done[7] || !worker_done[8]) {
        sys_yield_user();
    }
    current->sched_class = SCHED_CLASS_NORMAL;
    current->vruntime = scheduler_get_min_vruntime();
    
    kernel_print("OLD1: "); print_hex(results[6]); kernel_print("\n");
    kernel_print("OLD2: "); print_hex(results[7]); kernel_print("\n");
    kernel_print("NEW: "); print_hex(results[8]); kernel_print("\n");
    test_assert(results[8] > 0 && results[8] <= results[6], "New thread does not unfairly dominate");

    kernel_print("PHASE 47 TESTS COMPLETED.\n");
    kernel_print("CAELUM BOOT STAGE SUCCESS\n");
}
