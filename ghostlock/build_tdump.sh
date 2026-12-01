#!/bin/bash
set -e
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
W=/mnt/d/Data/Work/Project/IQOO-Neo5S
mkdir -p /home/builder/tdump
cp "$W/ghostlock/tdump.c" /home/builder/tdump/tdump.c
cp "$W/ghostlock/Kbuild.tdump" /home/builder/tdump/Makefile
cd /home/builder/tdump
make -C /home/builder/kernel-54/out-dev2 M=$PWD ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- clean >/dev/null 2>&1 || true
make -C /home/builder/kernel-54/out-dev2 M=$PWD ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- modules 2>&1 | tail -25
ls -l tdump.ko
cp tdump.ko "$W/ksu-build/tdump_clang.ko"
python3 "$W/ghostlock/elf_patch_dev.py" "$W/ksu-build/tdump_clang.ko" "$W/ksu-build/tdump_dev.ko"
echo "=== sections ==="
llvm-readelf -S "$W/ksu-build/tdump_dev.ko" | grep -E "this_module|versions|modinfo"
echo "=== undefined ==="
aarch64-linux-gnu-nm -u "$W/ksu-build/tdump_dev.ko" | head -40
ls -l "$W/ksu-build/tdump_dev.ko"
echo TD_DONE
