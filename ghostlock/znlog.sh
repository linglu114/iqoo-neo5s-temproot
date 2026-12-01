#!/system/bin/sh
logcat -d -t 4000 2>/dev/null | grep -iE "zygisk|zn-" | tail -25
echo "--- kernel ---"
dmesg 2>/dev/null | grep -iE "zygisk|zn_" | tail -10