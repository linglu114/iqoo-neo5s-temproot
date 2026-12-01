#!/system/bin/sh
echo "uptime=$(uptime)"
echo "boot=$(getprop sys.boot_completed)"
echo "enforce=$(getenforce)"
echo "uname=$(uname -s)"
echo "ss=$(pidof system_server) lspd=$(pidof lspd)"
echo "--- modules ---"
grep -iE "kernelsu|fixuts" /proc/modules || echo "no-kmod"
echo "--- ls su ---"
ls -l /system/bin/su 2>&1
echo "--- znctl ---"
/data/adb/ksu/bin/znctl status 2>&1 | head -10
echo "--- maps vector ---"
grep -c vector /proc/$(pidof system_server)/maps 2>&1
echo "--- dex2oat mounts ---"
grep -c dex2oat /proc/mounts
echo "--- lspd monitor ---"
ls -l /data/adb/lspd/monitor 2>&1
