#!/bin/sh
set -e

echo "[BUILD] Compiling kernel stub..."
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -c kernel/arch/x86_64/boot.S -o boot.o
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -c kernel/arch/x86_64/gdt.S -o gdt.o
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -c kernel/arch/x86_64/idt.S -o idt.o
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -c kernel/arch/x86_64/cpu.S -o cpu.o
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -c kernel/arch/x86_64/early_mem.c -o early_mem.o
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -c kernel/arch/x86_64/acpi.c -o acpi.o
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -c kernel/arch/x86_64/smp.c -o smp.o
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -c kernel/arch/x86_64/smp.S -o smp_asm.o
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/object.c -o object.o

clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/handle.c -o handle.o
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/error.c -o error.o
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/panic.c -o panic.o
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/process.c -o process.o

clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/thread.c -o thread.o
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -c kernel/arch/x86_64/switch.S -o switch.o
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -c kernel/arch/x86_64/syscall.S -o syscall_asm.o
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -c kernel/arch/x86_64/syscall.c -o syscall.o

clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/pmm.c -o pmm.o

clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/slab.c -o slab.o

clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/dma.c -o dma.o
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/numa.c -o numa.o

clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/paging.c -o paging.o

clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/vmm.c -o vmm.o

clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/tlb.c -o tlb.o

clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/ipc.c -o ipc.o



clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/scheduler.c -o scheduler.o

clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -mcmodel=kernel \
      -c kernel/core/test_sched.c -o test_sched.o


echo "[BUILD] Linking kernel..."
ld.lld -m elf_x86_64 -nostdlib -static -T kernel/arch/x86_64/linker.ld boot.o gdt.o idt.o cpu.o early_mem.o acpi.o smp.o smp_asm.o object.o handle.o error.o panic.o process.o scheduler.o thread.o switch.o syscall_asm.o syscall.o pmm.o numa.o slab.o dma.o paging.o vmm.o tlb.o ipc.o test_sched.o -o caelum.elf

echo "[BUILD] Fetching Limine..."
git config --global --add safe.directory '*'
if [ ! -d "limine" ]; then
    git clone https://github.com/limine-bootloader/limine.git --branch=v8.x-binary --depth=1
fi

echo "[BUILD] Building Limine utility..."
make -C limine || echo "Limine make failed, proceeding without bios-install"

echo "[BUILD] Preparing ISO root..."
mkdir -p iso_root
cp caelum.elf limine.conf limine/limine-uefi-cd.bin iso_root/
mkdir -p iso_root/EFI/BOOT
cp limine/BOOTX64.EFI iso_root/EFI/BOOT/
cp limine/BOOTIA32.EFI iso_root/EFI/BOOT/

echo "[BUILD] Creating ISO..."
xorriso -as mkisofs \
        -no-emul-boot -boot-load-size 4 -boot-info-table \
        --efi-boot limine-uefi-cd.bin \
        -efi-boot-part --efi-boot-image --protective-msdos-label \
        iso_root -o caelum.iso

echo "[TEST] Running QEMU headlessly (UEFI)..."
timeout 120 qemu-system-x86_64 -M q35 -smp 1 -m 512M -bios /usr/share/ovmf/OVMF.fd -display none -serial stdio -cdrom caelum.iso -no-reboot > qemu_output.txt 2> qemu_stderr.log || true

echo "[VERIFY] Checking serial output for success string..."
if grep -q "MEMORY INIT SUCCESS" qemu_output.txt && \
   grep -q "ACPI INIT SUCCESS" qemu_output.txt && \
   grep -q "CAELUM BOOT STAGE SUCCESS" qemu_output.txt; then
    echo "====================================="
    echo "SUCCESS: Kernel booted, memory initialized, and ACPI tables discovered!"
    echo "====================================="
    exit 0
else
    echo "====================================="
    echo "FAILURE: Kernel did not output required strings."
    echo "====================================="
    cat qemu_output.txt
    exit 1
fi