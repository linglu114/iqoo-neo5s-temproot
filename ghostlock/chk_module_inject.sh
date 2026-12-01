#!/system/bin/sh
echo "--- ss maps yinshibai ---"
grep -c yinshibai /proc/$(pidof system_server)/maps 2>&1
grep -m2 yinshibai /proc/$(pidof system_server)/maps 2>&1 | cut -c1-160
echo "--- fake location pkg ---"
pm path com.yinshibai.location 2>&1
echo "--- modules db ---"
ls -l /data/adb/lspd/config/modules_config.db* 2>&1
echo "--- latest verbose tail ---"
L=$(ls -t /data/adb/lspd/log/verbose_*.log 2>/dev/null | head -1)
echo "LOG=$L"
tail -25 "$L" 2>&1 | cut -c1-200
echo "--- logcat vector ---"
logcat -d -t 800 2>/dev/null | grep -iE "vector|Vectord|lspd|Zygisk" | tail -12 | cut -c1-200
