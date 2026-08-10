#!/bin/sh
set -e

echo "[BUILD] Compiling kernel stub..."
clang -target x86_64-pc-none-elf \
      -ffreestanding \
      -mno-red-zone \
      -c kernel/arch/x86_64/boot.S -o boot.o

echo "[BUILD] Linking kernel..."
ld.lld -m elf_x86_64 -nostdlib -static -T kernel/arch/x86_64/linker.ld boot.o -o caelum.elf

echo "[BUILD] Fetching Limine..."
git clone https://github.com/limine-bootloader/limine.git --branch=v8.x-branch-binary --depth=1

echo "[BUILD] Building Limine utility..."
make -C limine

echo "[BUILD] Preparing ISO root..."
mkdir -p iso_root
cp caelum.elf limine.conf limine/limine-bios.sys limine/limine-bios-cd.bin limine/limine-uefi-cd.bin iso_root/
mkdir -p iso_root/EFI/BOOT
cp limine/BOOTX64.EFI iso_root/EFI/BOOT/
cp limine/BOOTIA32.EFI iso_root/EFI/BOOT/

echo "[BUILD] Creating ISO..."
xorriso -as mkisofs -b limine-bios-cd.bin \
        -no-emul-boot -boot-load-size 4 -boot-info-table \
        --efi-boot limine-uefi-cd.bin \
        -efi-boot-part --efi-boot-image --protective-msdos-label \
        iso_root -o caelum.iso

./limine/limine bios-install caelum.iso

echo "[TEST] Running QEMU headlessly..."
timeout 10 qemu-system-x86_64 -nographic -cdrom caelum.iso -serial stdio -no-reboot -d in_asm,int,cpu_reset > qemu_output.txt || true

echo "[VERIFY] Checking serial output for success string..."
if grep -q "CAELUM BOOT STAGE SUCCESS" qemu_output.txt; then
    echo "====================================="
    echo "SUCCESS: Kernel booted and executed!"
    echo "====================================="
    exit 0
else
    echo "====================================="
    echo "FAILURE: Kernel did not output success string."
    echo "====================================="
    cat qemu_output.txt
    exit 1
fi
