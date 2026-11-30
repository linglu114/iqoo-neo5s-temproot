#!/bin/bash
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
cd /home/builder/ksunext/kernel || exit 1
llvm-readelf -r kernelsu.ko | awk '/rela.gnu.linkonce.this_module/{f=1} f{print} f&&/^$/{exit}' | head -10
echo "=== section size ==="
llvm-readelf -S kernelsu.ko | grep -E "this_module"
echo ALLDONE
