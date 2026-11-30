#!/bin/bash
for u in \
 "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/refs/heads/master/clang-r383902.tar.gz" \
 "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/refs/heads/android11-release/clang-r383902.tar.gz" \
 "https://android.googlesource.com/platform/prebuilts/clang/host/linux-x86/+archive/refs/heads/android11-release/clang-r383902b.tar.gz" ; do
  echo "== $u"
  curl -s -o /dev/null -w "%{http_code} %{size_download}\n" --max-time 40 -r 0-100 "$u"
done
