#!/system/bin/sh
ZN=/data/adb/ksu/bin/znctl
[ -x $ZN ] || ZN=/data/adb/modules/zygisksu/bin/znctl
echo "znctl=$ZN"
$ZN status 2>&1
echo "=== dump-zn ==="
$ZN dump-zn 2>&1 | head -40