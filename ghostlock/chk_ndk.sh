#!/bin/bash
cd /home/builder
ls -ld android-ndk-r28 ndk-r28.zip 2>&1
ls android-ndk-r28/toolchains/llvm/prebuilt/ 2>&1
/home/builder/android-ndk-r28/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android35-clang --version 2>&1 | head -3
