.intel_syntax noprefix
.section .data

.align 8
limine_base_revision:
    .quad 0x97520e5f5fecf17b # Limine base revision tag ID part 1
    .quad 0x4cbef443ce8b3353 # Limine base revision tag ID part 2
    .quad 0                  # Revision 0

.section .text
.global _start
_start:
    # Ensure interrupts are disabled
    cli

    # Ensure 16-byte stack alignment per System V ABI
    and rsp, -16

    # Initialize GDT
    call init_gdt

    # Initialize CPU features and CR registers
    call init_cpu

    # Initialize IDT
    call init_idt

    # Call early memory initialization (Phase 16)
    call early_mem_init

    # Call NUMA Architecture initialization (Phase 34)
    call numa_init

    # Call Physical Memory Manager initialization (Phase 31)
    call pmm_init

    # Call Kernel Heap Slab allocator initialization (Phase 32)
    call slab_init

    # Call Virtual Memory Manager initialization
    call vmm_init

    # Call Process and Thread initialization
    call process_subsystem_init
    call thread_subsystem_init

    # Call ACPI initialization (Phase 17)
    call acpi_init

    # Call SMP initialization (Phase 18)
    call smp_init

    # Output CAELUM BOOT STAGE SUCCESS
    mov dx, 0x3f8
    mov al, 'C'
    out dx, al
    mov al, 'A'
    out dx, al
    mov al, 'E'
    out dx, al
    mov al, 'L'
    out dx, al
    mov al, 'U'
    out dx, al
    mov al, 'M'
    out dx, al
    mov al, ' '
    out dx, al
    mov al, 'B'
    out dx, al
    mov al, 'O'
    out dx, al
    mov al, 'O'
    out dx, al
    mov al, 'T'
    out dx, al
    mov al, ' '
    out dx, al
    mov al, 'S'
    out dx, al
    mov al, 'T'
    out dx, al
    mov al, 'A'
    out dx, al
    mov al, 'G'
    out dx, al
    mov al, 'E'
    out dx, al
    mov al, ' '
    out dx, al
    mov al, 'S'
    out dx, al
    mov al, 'U'
    out dx, al
    mov al, 'C'
    out dx, al
    mov al, 'C'
    out dx, al
    mov al, 'E'
    out dx, al
    mov al, 'S'
    out dx, al
    mov al, 'S'
    out dx, al
    mov al, '\n'
    out dx, al


.halt:
    sti
    hlt
    jmp .halt
