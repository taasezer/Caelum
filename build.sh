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

echo "[BUILD] Linking kernel..."
ld.lld -m elf_x86_64 -nostdlib -static -T kernel/arch/x86_64/linker.ld boot.o gdt.o idt.o cpu.o early_mem.o acpi.o smp.o smp_asm.o -o caelum.elf

echo "[BUILD] Fetching Limine..."
git config --global --add safe.directory '*'
rm -rf limine
git clone https://github.com/limine-bootloader/limine.git --branch=v8.x-binary --depth=1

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
timeout 10 qemu-system-x86_64 -M q35 -smp 4 -m 512M -bios /usr/share/ovmf/OVMF.fd -display none -serial stdio -cdrom caelum.iso -no-reboot -d in_asm,int,cpu_reset > qemu_output.txt || true

echo "[VERIFY] Checking serial output for success string..."
if grep -q "CAELUM BOOT STAGE SUCCESS" qemu_output.txt && grep -q "CAELUM EXCEPTION" qemu_output.txt && grep -q "CAELUM MEMORY INIT SUCCESS" qemu_output.txt && grep -q "CAELUM ACPI INIT SUCCESS" qemu_output.txt && grep -q "CAELUM SMP INIT SUCCESS" qemu_output.txt; then
    echo "====================================="
    echo "SUCCESS: Kernel booted, exception handler executed, memory initialized, and ACPI tables discovered!"
    echo "====================================="
    exit 0
else
    echo "====================================="
    echo "FAILURE: Kernel did not output required strings."
    echo "====================================="
    cat qemu_output.txt
    exit 1
fi
