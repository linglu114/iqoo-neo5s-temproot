#!/bin/bash
set -e
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
W=/mnt/d/Data/Work/Project/IQOO-Neo5S
python3 "$W/ghostlock/elf_patch_dev.py" /tmp/ksu_prod_raw.ko "$W/ksu-build/kernelsu_prod.ko"
echo "=== sections ==="
llvm-readelf -S "$W/ksu-build/kernelsu_prod.ko" | grep -E "this_module|__versions|modinfo"
echo "=== modinfo ==="
llvm-objcopy --dump-section .modinfo=/tmp/mip.bin "$W/ksu-build/kernelsu_prod.ko"
tr '\0' '\n' < /tmp/mip.bin | head -10
echo "=== undefined ==="
aarch64-linux-gnu-nm -u "$W/ksu-build/kernelsu_prod.ko" | wc -l
ls -l "$W/ksu-build/kernelsu_prod.ko"
