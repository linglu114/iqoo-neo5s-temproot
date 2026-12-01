#!/bin/bash
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
K=/home/builder/ksunext/kernel
OUT=/home/builder/kernel-54/out-dev
W=/mnt/d/Data/Work/Project/IQOO-Neo5S
set -e
echo "=== patch probes ==="
python3 "$W/ghostlock/patch_dbg54.py"
echo "=== clean ==="
cd "$K"
make -C "$OUT" M="$K" src="$K" ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- CONFIG_KSU=m KCFLAGS="-std=gnu11 -DKSU_PROBE_ENABLED -DKSU_NO_KRETPROBE -DKSU_SKIP_SEARCH_MANAGER" clean 2>&1 | tail -2
echo "=== build ==="
make -C "$OUT" M="$K" src="$K" ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- CONFIG_KSU=m KCFLAGS="-std=gnu11 -DKSU_PROBE_ENABLED -DKSU_NO_KRETPROBE -DKSU_SKIP_SEARCH_MANAGER" modules 2>&1 | tail -25
echo "=== artifacts ==="
ls -l "$K"/kernelsu.ko
echo ALLDONE
