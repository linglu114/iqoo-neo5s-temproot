#!/bin/bash
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
K="/mnt/d/Data/Work/Project/IQOO-Neo5S/ksu-build/hello54_cfi.ko"
ls -l "$K"
llvm-readelf -S "$K" | grep -E "this_module|__versions"
llvm-readelf -r "$K" | awk '/rela.gnu.linkonce.this_module/{f=1} f{print} f&&/^$/{exit}' | head -6
llvm-objcopy --dump-section .modinfo=/tmp/mh2.bin "$K"
tr '\0' '\n' < /tmp/mh2.bin
echo "=== undef ==="
llvm-nm -u "$K" | wc -l
echo ALLDONE
