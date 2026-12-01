#!/bin/bash
cd /home/builder
unzip -q -o ndk-r28.zip 2>&1 | tail -5
echo "UNZIP_RC=$?"
du -sh android-ndk-r28
ls android-ndk-r28/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android35-clang
