#!/bin/bash
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
cd /home/builder/hello || exit 1
make -C /home/builder/kernel-54/out-dev M=/home/builder/hello ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- clean 2>&1 | tail -2
make -C /home/builder/kernel-54/out-dev M=/home/builder/hello ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- modules 2>&1 | tail -20
ls -l hello.ko
llvm-readelf -S hello.ko | grep -E "this_module|versions|cfi"
llvm-nm hello.ko | grep -E "__cfi_check|cfi_jt|init_module" | head
cp hello.ko "/mnt/d/Data/Work/Project/IQOO-Neo5S/ksu-build/hello54_clang.ko"
echo ALLDONE
