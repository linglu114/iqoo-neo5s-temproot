#!/system/bin/sh
L=$(ls -t /data/adb/lspd/log/*.log 2>/dev/null | head -1)
echo "latest=$L"
echo "--- verbose tail ---"
tail -40 "$L" 2>/dev/null
echo "--- grep serial/system ---"
grep -iE "serial|system_server|inject|binder" "$L" 2>/dev/null | tail -15