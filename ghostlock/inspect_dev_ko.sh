#!/bin/bash
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
K=/home/builder/ksunext/kernel
cd "$K" || exit 1
echo "=== sections ==="
llvm-readelf -S kernelsu.ko | grep -E "this_module|__versions|cfi|text|symtab|modinfo"
echo "=== symbols ==="
llvm-nm kernelsu.ko 2>/dev/null | grep -E "(__cfi_check|cfi_jt|init_module|cleanup_module)$" | head -20
echo "=== modinfo ==="
llvm-objcopy --dump-section .modinfo=/tmp/mi_dev.bin kernelsu.ko 2>/dev/null
tr '\0' '\n' < /tmp/mi_dev.bin | grep -E "vermagic|import_ns|name=" | head -10
echo "=== versions ==="
llvm-readelf -x __versions kernelsu.ko 2>&1 | head -12
echo "=== undefined count ==="
llvm-nm -u kernelsu.ko | wc -l
echo ALLDONE
