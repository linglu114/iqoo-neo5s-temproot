#!/bin/bash
set -x
export PATH=/home/builder/clang11/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
DEVCFG=/mnt/d/Data/Work/Project/IQOO-Neo5S/ksu-build/device_config
cd /home/builder/kernel-54 || exit 1
mkdir -p out-dev2
cp "$DEVCFG" out-dev2/.config
make ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- O=out-dev2 olddefconfig 2>&1 | tail -20
echo '=== CONFIG DELTA (requested|effective) ==='
grep -cE '^CONFIG_' out-dev2/.config
make ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- O=out-dev2 modules_prepare -j"$(nproc)" 2>&1 | tail -15
mkdir -p out-dev2/security/selinux
./out-dev2/scripts/selinux/genheaders/genheaders out-dev2/security/selinux/flask.h out-dev2/security/selinux/av_permissions.h && echo GENHDR_OK
ls -l out-dev2/security/selinux/flask.h out-dev2/security/selinux/av_permissions.h
echo SETUP_DEV2_DONE