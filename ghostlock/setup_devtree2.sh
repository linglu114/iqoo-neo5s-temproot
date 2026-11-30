#!/bin/bash
set -x
export PATH=/home/builder/clang11/bin:$PATH
cd /home/builder/kernel-54 || exit 1
mkdir -p out-dev
cp "/mnt/d/Data/Work/Project/IQOO-Neo5S/ksu-build/device_config" out-dev/.config
make ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- O=out-dev olddefconfig 2>&1 | tail -20
echo "=== key config ==="
grep -E "CONFIG_(CFI_CLANG|LTO_CLANG|THINLTO|MODVERSIONS|STACKPROTECTOR|CFI_PERMISSIVE|CC_IS_CLANG)" out-dev/.config
echo "=== modules_prepare ==="
make ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- O=out-dev modules_prepare 2>&1 | tail -30
echo "=== selinux headers ==="
./out-dev/scripts/selinux/genheaders/genheaders out-dev/security/selinux/flask.h out-dev/security/selinux/av_permissions.h 2>&1 | tail -3
ls -l out-dev/security/selinux/flask.h out-dev/security/selinux/av_permissions.h 2>&1
echo ALLDONE
