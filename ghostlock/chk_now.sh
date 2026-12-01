#!/system/bin/sh
echo "uptime: $(uptime)"
echo "boot: $(getprop sys.boot_completed)"
echo "enforce: $(getenforce)"
echo "ss: $(pidof system_server) lspd: $(pidof lspd)"
cat /proc/modules 2>/dev/null | grep -iE "kernelsu|fixuts" || echo "no-kmod"
echo "uname: $(uname -s)"
ls -l /system/bin/su 2>&1
cat /proc/loadavg
