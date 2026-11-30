#!/bin/bash
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
cd /home/builder/kernel-54 || exit 1
ls -l out-dev/scripts/selinux/genheaders/ 2>&1 | head -5
mkdir -p out-dev/security/selinux
if [ ! -x out-dev/scripts/selinux/genheaders/genheaders ]; then
  make ARCH=arm64 LLVM=1 CROSS_COMPILE=aarch64-linux-gnu- O=out-dev scripts 2>&1 | tail -5
fi
./out-dev/scripts/selinux/genheaders/genheaders out-dev/security/selinux/flask.h out-dev/security/selinux/av_permissions.h 2>&1 | tail -3
ls -l out-dev/security/selinux/flask.h out-dev/security/selinux/av_permissions.h 2>&1
echo ALLDONE
