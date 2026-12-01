#!/system/bin/sh
echo "whoami=$(id)"
echo "enforce=$(getenforce)"
echo "uname=$(uname -s)"
echo "ss=$(pidof system_server) lspd=$(pidof lspd) zygiskd=$(pidof zygiskd)"
echo "--- znctl path ---"
ls -l /data/adb/ksu/bin/znctl /data/adb/modules/zygisksu/bin/zygiskd 2>&1
echo "--- znctl status ---"
/data/adb/modules/zygisksu/bin/zygiskd status 2>&1 | head -14
echo "--- modules ---"
grep -iE "kernelsu|fixuts" /proc/modules
echo "--- manager ---"
ls -d /data/adb/modules/* 2>&1
echo "--- lspd cli ---"
/data/adb/lspd/cli status 2>&1 | head -6
echo "--- maps vector ---"
grep -c vector /proc/$(pidof system_server)/maps 2>&1
echo "--- fake location in ss ---"
grep -c yinshibai /proc/$(pidof system_server)/maps 2>&1
echo "--- dex2oat mounts ---"
grep -c dex2oat /proc/mounts
