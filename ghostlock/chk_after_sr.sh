#!/system/bin/sh
export PATH=/data/adb/modules/zygisksu/bin:$PATH
echo BOOT=$(getprop sys.boot_completed)
echo UPTIME=$(cat /proc/uptime)
znctl status 2>&1 | head -20
echo ===PS===
ps -A -o PID,NAME 2>/dev/null | grep -E 'zn-daemon|zygote|lspd'
echo ===MODULES===
cat /proc/modules | grep -i kernelsu