#!/system/bin/sh
echo "---zn logcat (full)---"
logcat -d 2>/dev/null | grep -i -E "zn-|zygisk|inject" | tail -60
echo "---modules_info---"
cat /data/adb/zygisksu/modules_info 2>/dev/null | head -c 2000
echo ""
echo "---zygisksu dir---"
ls -l /data/adb/zygisksu 2>/dev/null
