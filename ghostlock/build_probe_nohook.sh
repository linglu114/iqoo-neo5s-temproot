#!/bin/bash
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
K=/home/builder/ksunext/kernel
OUT=/home/builder/kernel-54/out-dev
cd "$K" || exit 1
echo "=== clean ==="
make -C "$OUT" M="$K" src="$K" ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- CONFIG_KSU=m KCFLAGS="-std=gnu11 -DKSU_PROBE_ENABLED -DKSU_NO_KRETPROBE -DKSU_SKIP_SEARCH_MANAGER -DKSU_SKIP_SYSCALL_HOOK -DKSU_KEEP_PERMISSIVE" clean 2>&1 | tail -3
echo "=== build ==="
make -C "$OUT" M="$K" src="$K" ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- CONFIG_KSU=m KCFLAGS="-std=gnu11 -DKSU_PROBE_ENABLED -DKSU_NO_KRETPROBE -DKSU_SKIP_SEARCH_MANAGER -DKSU_SKIP_SYSCALL_HOOK -DKSU_KEEP_PERMISSIVE" modules 2>&1 | tail -40
echo "=== artifacts ==="
ls -l "$K"/kernelsu.ko 2>&1
echo ALLDONE