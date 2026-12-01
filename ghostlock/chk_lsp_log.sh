#!/system/bin/sh
echo '--- lspd log files ---'
ls -lt /data/adb/lspd/log/ 2>/dev/null | head -5
echo '--- latest verbose tail 30 ---'
L=$(ls -t /data/adb/lspd/log/verbose_*.log 2>/dev/null | head -1); echo "file=$L"; tail -30 "$L" 2>/dev/null
echo '--- logcat all buffers LSPosed ---'
logcat -d -b all 2>/dev/null | grep -iE 'LSPosed|zygisk' | tail -20
echo DONE