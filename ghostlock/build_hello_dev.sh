#!/bin/bash
set -e
cd "/mnt/d/Data/Work/Project/IQOO-Neo5S"
python3 ghostlock/elf_patch_dev.py ksu-build/hello54_clang.ko ksu-build/hello54_dev.ko
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
llvm-readelf -S ksu-build/hello54_dev.ko | grep -E "this_module|__versions|modinfo"
echo "=== rela ==="
llvm-readelf -r ksu-build/hello54_dev.ko | awk '/rela.gnu.linkonce.this_module/{f=1} f{print} f&&/^$/{exit}' | head -6
echo "=== modinfo ==="
llvm-objcopy --dump-section .modinfo=/tmp/mi5.bin ksu-build/hello54_dev.ko
tr '\0' '\n' < /tmp/mi5.bin
echo "=== size ==="
ls -l ksu-build/hello54_dev.ko
