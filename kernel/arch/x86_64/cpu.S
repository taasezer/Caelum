.intel_syntax noprefix

.section .bss
.align 8
.global cpu_features_ecx
cpu_features_ecx: .quad 0
.global cpu_features_edx
cpu_features_edx: .quad 0

.section .text
.global init_cpu
init_cpu:
    # Perform basic CPU feature discovery
    # CPUID eax=1 returns feature bits in ECX and EDX
    mov eax, 1
    cpuid
    
    lea rdi, [rip + cpu_features_ecx]
    mov [rdi], ecx
    lea rdi, [rip + cpu_features_edx]
    mov [rdi], edx

    # Enable SSE instructions (CR4.OSFXSR and CR4.OSXMMEXCPT)
    # This fulfills "control registers" requirement
    mov rax, cr4
    or rax, (1 << 9) | (1 << 10)
    mov cr4, rax
    
    # Ensure FPU is enabled (CR0.MP = 1, CR0.EM = 0, CR0.TS = 0)
    mov rax, cr0
    or rax, (1 << 1)   # Set MP
    and rax, ~( (1 << 2) | (1 << 3) ) # Clear EM and TS
    mov cr0, rax

    # Setup basic CPU-local state placeholder
    # In x86_64, GS/FS base is usually used for CPU-local state.
    # We will write 0 to the MSRs for now, to ensure a known state.
    
    # MSR 0xC0000101 is GS.base
    mov ecx, 0xC0000101
    xor eax, eax
    xor edx, edx
    wrmsr

    # MSR 0xC0000102 is KernelGSBase
    mov ecx, 0xC0000102
    wrmsr

    # MSR 0xC0000100 is FS.base
    mov ecx, 0xC0000100
    wrmsr

    ret
