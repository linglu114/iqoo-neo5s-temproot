#!/bin/bash
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
K="/mnt/d/Data/Work/Project/IQOO-Neo5S/ksu-build/kernelsu_54.ko"
echo "=== sections ==="
llvm-readelf -S "$K" | grep -E "this_module|__versions"
echo "=== rela ==="
llvm-readelf -r "$K" | awk '/rela.gnu.linkonce.this_module/{f=1} f{print} f&&/^$/{exit}' | head -6
echo "=== modinfo ==="
llvm-objcopy --dump-section .modinfo=/tmp/mi_final.bin "$K"
tr '\0' '\n' < /tmp/mi_final.bin | grep -E "vermagic|name=|import_ns"
echo "=== undef symbols ==="
llvm-nm -u "$K" | wc -l
llvm-nm -u "$K" | head -40
echo ALLDONE
