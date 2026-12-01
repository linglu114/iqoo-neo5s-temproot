#!/system/bin/sh
L=$(ls -t /data/adb/lspd/log/verbose_*.log | head -1)
echo "LOG=$L"
tail -60 "$L" 2>/dev/null | grep -viE "openDexFile|InvocationTarget|^\s+at |DynamicLoadDetect|No implementation"
echo "=== logcat dex2oat ==="
logcat -d -t 2000 2>/dev/null | grep -iE "dex2oat|VectorDex2Oat|VectorNative" | tail -15
