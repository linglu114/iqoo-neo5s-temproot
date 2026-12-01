#!/system/bin/sh
echo "--- logcat all zn ---"
logcat -d 2>/dev/null | grep -i -E "zn-|zygisk" | tail -40
