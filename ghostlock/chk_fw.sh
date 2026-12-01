#!/system/bin/sh
echo "--- framework log ---"
logcat -d 2>/dev/null | grep -iE "VectorFramework|LSPosed|libxposed|yinshibai" | tail -25 | cut -c1-200
echo "--- dex2oat errors ---"
logcat -d 2>/dev/null | grep -iE "VectorDex2Oat|dex2oat.*(error|fail)" | tail -15 | cut -c1-200
echo "--- modules log ---"
L=$(ls -t /data/adb/lspd/log/modules_*.log 2>/dev/null | head -1)
echo "MODLOG=$L"
cat "$L" 2>&1 | tail -30 | cut -c1-200
