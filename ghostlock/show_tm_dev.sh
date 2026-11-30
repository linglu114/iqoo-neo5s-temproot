#!/bin/bash
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
cd /home/builder/ksunext/kernel || exit 1
echo "=== this_module rela ==="
llvm-readelf -r kernelsu.ko | grep -A4 "this_module" | head -12
echo "=== this_module head ==="
llvm-objdump -s -j .gnu.linkonce.this_module kernelsu.ko | head -8
echo "=== init/exit symbols ==="
llvm-nm kernelsu.ko | grep -E " (init_module|cleanup_module)" 
echo ALLDONE
