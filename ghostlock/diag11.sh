#!/system/bin/sh
echo "--- zygote-blacklist list ---"
/data/adb/ksu/bin/znctl zygote-blacklist list 2>&1
echo "--- zygote-names ---"
/data/adb/ksu/bin/znctl zygote-names 2>&1
echo "--- zn daemon log ---"
logcat -d 2>/dev/null | grep -i "zn-daemon" | tail -20
