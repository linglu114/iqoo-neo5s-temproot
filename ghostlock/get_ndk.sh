#!/bin/bash
set -e
cd /home/builder
if [ -d android-ndk-r28 ]; then echo "already present"; exit 0; fi
URL=https://dl.google.com/android/repository/android-ndk-r28-linux.zip
echo "downloading $URL"
curl -sSL --max-time 1800 -o ndk-r28.zip "$URL"
ls -l ndk-r28.zip
unzip -q ndk-r28.zip
ls -d android-ndk-r28
/home/builder/android-ndk-r28/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android35-clang --version | head -3
