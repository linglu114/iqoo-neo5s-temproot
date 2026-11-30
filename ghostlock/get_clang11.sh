#!/bin/bash
set -e
cd /home/builder
if [ ! -x /home/builder/clang11/bin/clang ]; then
  echo "downloading..."
  curl -sL --max-time 900 -o clang11.tar.gz "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/refs/heads/android11-release/clang-r383902.tar.gz"
  ls -l clang11.tar.gz
  mkdir -p clang11
  tar xzf clang11.tar.gz -C clang11
  chmod +x clang11/bin/* 2>/dev/null || true
fi
/home/builder/clang11/bin/clang --version
