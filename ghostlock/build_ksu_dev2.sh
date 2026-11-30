#!/bin/bash
set -e
W=/mnt/d/Data/Work/Project/IQOO-Neo5S
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
cp /home/builder/ksunext/kernel/kernelsu.ko "$W/ksu-build/kernelsu_raw.ko"
llvm-strip --strip-debug "$W/ksu-build/kernelsu_raw.ko"
echo "raw stripped size=$(stat -c %s "$W/ksu-build/kernelsu_raw.ko")"
python3 "$W/ghostlock/elf_patch_dev.py" "$W/ksu-build/kernelsu_raw.ko" "$W/ksu-build/kernelsu_dev.ko"
echo "=== sections ==="
llvm-readelf -S "$W/ksu-build/kernelsu_dev.ko" | grep -E "this_module|__versions|modinfo"
echo "=== rela ==="
llvm-readelf -r "$W/ksu-build/kernelsu_dev.ko" | awk '/rela.gnu.linkonce.this_module/{f=1} f{print} f&&/^$/{exit}' | head -6
echo "=== modinfo ==="
llvm-objcopy --dump-section .modinfo=/tmp/mik.bin "$W/ksu-build/kernelsu_dev.ko"
tr '\0' '\n' < /tmp/mik.bin | head -20
echo "=== undefined ==="
aarch64-linux-gnu-nm -u "$W/ksu-build/kernelsu_dev.ko" | wc -l
ls -l "$W/ksu-build/kernelsu_dev.ko"
