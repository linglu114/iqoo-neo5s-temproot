#!/system/bin/sh
echo "=== znctl status ==="
znctl status 2>&1
echo "=== logcat vector ==="
logcat -d -t 500 2>/dev/null | grep -iE "lspd|vector|lsposed|zygisk" | tail -20