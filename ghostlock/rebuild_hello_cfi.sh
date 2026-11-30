#!/bin/bash
export PATH=/home/builder/clang11/bin:/usr/local/bin:/usr/bin:/bin
W=/mnt/d/Data/Work/Project/IQOO-Neo5S
OBJCOPY=/usr/bin/aarch64-linux-gnu-objcopy
cp "$W/ksu-build/hello54_clang.ko" "$W/ksu-build/hello54_cfi.ko"
llvm-strip --strip-debug "$W/ksu-build/hello54_cfi.ko"
echo "stripped size=$(stat -c %s "$W/ksu-build/hello54_cfi.ko")"
sed -i 's#OBJCOPY = "/home/builder/clang11/bin/llvm-objcopy"#OBJCOPY = "/usr/bin/aarch64-linux-gnu-objcopy"#' "$W/ghostlock/patch_hello_wsl.py"
python3 "$W/ghostlock/patch_hello_wsl.py" "$W/ksu-build/hello54_cfi.ko"
echo "=== verify ==="
llvm-readelf -S "$W/ksu-build/hello54_cfi.ko" | grep -E "this_module|__versions|symtab"
llvm-readelf -r "$W/ksu-build/hello54_cfi.ko" | awk '/rela.gnu.linkonce.this_module/{f=1} f{print} f&&/^$/{exit}' | head -6
llvm-objcopy --dump-section .modinfo=/tmp/mh4.bin "$W/ksu-build/hello54_cfi.ko"
tr '\0' '\n' < /tmp/mh4.bin
echo "=== sizes ==="
ls -l "$W/ksu-build/hello54_cfi.ko"
echo ALLDONE
