#!/bin/bash
# 生产版：无探针（不带 -DKSU_PROBE_ENABLED），保留 5.4 必需补丁
set -e
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
cd /home/builder/ksunext/kernel
make -C /home/builder/kernel-54/out-dev2 M=$PWD src=$PWD ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- CONFIG_KSU=m KCFLAGS="-std=gnu11 -DKSU_NO_KRETPROBE -DKSU_KEEP_PERMISSIVE -DKSU_DIRECT_TABLE_HOOK" modules 2>&1 | tail -20
echo "=== raw ==="
ls -l /home/builder/ksunext/kernel/kernelsu.ko
aarch64-linux-gnu-strip --strip-debug /home/builder/ksunext/kernel/kernelsu.ko -o /tmp/ksu_prod_raw.ko
ls -l /tmp/ksu_prod_raw.ko
echo ALLDONE
