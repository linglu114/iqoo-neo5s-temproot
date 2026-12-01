#!/bin/bash
cd /mnt/d/Data/Work/Project/IQOO-Neo5S/refs/ghostlock-app/src || exit 1
make clean >/dev/null 2>&1
FLAGS='-O2 -flto -Wall -Wextra -Wno-unused-parameter -Wno-sign-compare -Wno-unused-function -Icore -DTARGET_CONFIG_H="kernel/target.h" -std=c++23 -fno-rtti -D__ANDROID__'
make lsprivilege NDK_CC=aarch64-linux-gnu-gcc NDK_CXX=aarch64-linux-gnu-g++ CXXFLAGS="$FLAGS" -j4 2>&1 | grep -E 'error|Error|undefined|warning: .*fatal' | head -30
echo "---"
ls -l ../build/native/lsprivilege 2>&1
