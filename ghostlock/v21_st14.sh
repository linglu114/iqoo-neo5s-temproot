#!/system/bin/sh
echo '=== module db ==='
ls -la /data/adb/lspd/config/ 2>/dev/null
echo '=== logcat module load ==='
logcat -d -t 6000 2>/dev/null | grep -iE 'yinshibai|Fake Location|vector.*module|loaded module' | tail -15
echo '=== newest daemon log tail ==='
LOG=$(ls -t /data/adb/lspd/log/verbose_*.log 2>/dev/null | head -1); echo "LOG=$LOG"; tail -25 "$LOG" 2>/dev/null
echo DONE