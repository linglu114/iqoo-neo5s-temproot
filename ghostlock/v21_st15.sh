#!/system/bin/sh
LOG=$(ls -t /data/adb/lspd/log/verbose_*.log 2>/dev/null | head -1)
echo "LOG=$LOG size=$(wc -c < \"$LOG\" 2>/dev/null)"
grep -iE 'module|inject|load' "$LOG" 2>/dev/null | tail -20
echo '=== logcat filtered ==='
logcat -d -t 6000 2>/dev/null | grep -iE 'LSPosed|VectorDaemon|VectorService|VectorFramework|Zygisk' | grep -viE 'PackageManager|ResourcesManager' | tail -20
echo DONE