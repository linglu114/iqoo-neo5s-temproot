#!/bin/bash
set -e
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
cd /home/builder/ksunext/kernel
make -C /home/builder/kernel-54/out-dev2 M=$PWD src=$PWD ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- CONFIG_KSU=m KCFLAGS="-std=gnu11 -DKSU_PROBE_ENABLED -DKSU_NO_KRETPROBE -DKSU_SKIP_SEARCH_MANAGER -DKSU_KEEP_PERMISSIVE -DKSU_DIRECT_TABLE_HOOK" modules 2>&1 | tail -25
echo "=== artifacts ==="
ls -l /home/builder/ksunext/kernel/kernelsu.ko
echo ALLDONE
