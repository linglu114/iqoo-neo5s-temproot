#!/bin/bash
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
K=/home/builder/ksunext/kernel
OUT=/home/builder/kernel-54/out-dev
cd "$K" || exit 1
echo "=== clean ==="
make -C "$OUT" M="$K" src="$K" ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- CONFIG_KSU=m KCFLAGS="-std=gnu11" clean 2>&1 | tail -3
echo "=== build ==="
make -C "$OUT" M="$K" src="$K" ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- CONFIG_KSU=m KCFLAGS="-std=gnu11" modules 2>&1 | tail -60
echo "=== artifacts ==="
ls -l "$K"/kernelsu.ko 2>&1
echo ALLDONE
