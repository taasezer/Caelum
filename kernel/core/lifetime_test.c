#include "lifetime_test.h"
#include "../include/object.h"
#include <stdint.h>

#define ITERATIONS 100000

/* Statically allocated test object */
static struct kobject test_obj;

/* Atomic flag to signal destruction */
static uint32_t destructor_called_count = 0;

/* Atomic barrier to coordinate CPU startup */
static uint32_t cpus_ready = 0;

static void test_destroy(struct kobject* obj) {
    if (obj == &test_obj) {
        __atomic_fetch_add(&destructor_called_count, 1, __ATOMIC_RELAXED);
    }
}

void lifetime_test_execute(void) {
    /* BSP initializes the object */
    uint32_t id = __atomic_fetch_add(&cpus_ready, 1, __ATOMIC_RELAXED);
    if (id == 0) {
        kobject_init(&test_obj, KOBJECT_UNKNOWN, test_destroy);
        
        /* The object starts with refcount = 1.
         * The BSP holds this initial reference. 
         * To allow APs to participate, we don't drop the initial reference yet.
         * The APs will use try_retain since they don't strictly own it initially, 
         * or we can just let them all use kobject_retain if we guarantee the BSP 
         * doesn't release the final reference until all APs are done.
         * But to truly stress test, let's have all CPUs loop using try_retain and release.
         */
    }
    
    /* Wait for 4 CPUs to arrive */
    while (__atomic_load_n(&cpus_ready, __ATOMIC_RELAXED) < 4) {
        __builtin_ia32_pause();
    }
    
    for (int i = 0; i < ITERATIONS; i++) {
        if (kobject_try_retain(&test_obj)) {
            /* Do some "work" */
            __builtin_ia32_pause();
            
            kobject_release(&test_obj);
        }
    }
    
    /* Wait for all CPUs to finish the loop. We repurpose cpus_ready.
     * Actually, let's use another counter to synchronize completion.
     */
    static uint32_t cpus_done = 0;
    __atomic_fetch_add(&cpus_done, 1, __ATOMIC_RELAXED);
    
    while (__atomic_load_n(&cpus_done, __ATOMIC_RELAXED) < 4) {
        __builtin_ia32_pause();
    }
    
    /* Finally, the BSP drops the original initialization reference.
     * This should trigger the 1 -> 0 transition.
     */
    if (id == 0) {
        kobject_release(&test_obj);
        
        /* Verify destruction exactly once */
        uint32_t d_count = __atomic_load_n(&destructor_called_count, __ATOMIC_RELAXED);
        if (d_count == 1) {
            /* We print success! We don't have direct access to smp.c's lock here, 
             * so we'll just print it. (The other CPUs are halted or looping)
             */
            extern void kernel_print(const char*);
            kernel_print("CAELUM LIFETIME TEST SUCCESS\n");
        }
    }
}
