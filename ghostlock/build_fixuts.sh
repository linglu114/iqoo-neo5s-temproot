#!/bin/bash
set -e
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
W=/mnt/d/Data/Work/Project/IQOO-Neo5S
mkdir -p /home/builder/fixuts
cp "$W/ghostlock/fixuts.c" /home/builder/fixuts/fixuts.c
cp "$W/ghostlock/Kbuild.fixuts" /home/builder/fixuts/Makefile
cd /home/builder/fixuts
make -C /home/builder/kernel-54/out-dev2 M=$PWD ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- clean >/dev/null 2>&1 || true
make -C /home/builder/kernel-54/out-dev2 M=$PWD ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- modules 2>&1 | tail -15
ls -l fixuts.ko
cp fixuts.ko "$W/ksu-build/fixuts_clang.ko"
python3 "$W/ghostlock/elf_patch_dev.py" "$W/ksu-build/fixuts_clang.ko" "$W/ksu-build/fixuts_dev.ko"
llvm-readelf -S "$W/ksu-build/fixuts_dev.ko" | grep -E "this_module|modinfo" || true
aarch64-linux-gnu-nm -u "$W/ksu-build/fixuts_dev.ko"
ls -l "$W/ksu-build/fixuts_dev.ko"
echo FIXUTS_DONE
