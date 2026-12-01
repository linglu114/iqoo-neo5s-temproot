#!/bin/bash
cd /mnt/d/Data/Work/Project/IQOO-Neo5S/refs/ghostlock-app/src || exit 1
make clean >/dev/null 2>&1
make lsprivilege NDK_ROOT=/home/builder/android-ndk-r28 API=35 -j4 2>&1 | grep -E 'error|Error|undefined reference|warning: .*fatal' | head -40
echo "---"
ls -l ../build/native/lsprivilege 2>&1
file ../build/native/lsprivilege 2>&1
