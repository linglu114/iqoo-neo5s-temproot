#!/bin/bash
set -o pipefail
cd /mnt/d/Data/Work/Project/IQOO-Neo5S/refs/ghostlock-app/src || exit 1
make lsprivilege NDK_CC=aarch64-linux-gnu-gcc NDK_CXX=aarch64-linux-gnu-g++ -j4 2>&1 | tail -40
echo "MAKE_EXIT=$?"
ls -l ../build/native/lsprivilege 2>&1
