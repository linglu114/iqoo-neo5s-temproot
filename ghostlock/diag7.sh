#!/system/bin/sh
echo "--- old token 2kHSG ---"
grep -rl "2kHSG4zTJ6L8xBDO2sadBz" /data/adb /data/local /data/system 2>/dev/null | head
echo "--- new token P9NJ ---"
grep -rl "P9NJqlVu2WvNgMdKFCpdd5" /data/adb /data/local /data/system 2>/dev/null | head
echo "--- znctl help ---"
/data/adb/ksu/bin/znctl --help 2>&1 | head -20
echo "--- zygote env full check ---"
tr '\0' '\n' < /proc/$(pidof zygote64)/environ | grep -i -E "P9NJ|2kHSG"
