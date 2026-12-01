#!/system/bin/sh
echo '=== ps ==='
ps -A -o PID,NAME 2>/dev/null | grep -E 'lspd|vectord'
echo '=== lspd dir now ==='
ls -la /data/adb/lspd/ 2>/dev/null
echo '=== log size / tail ==='
L=/data/adb/lspd/log/verbose_2026-12-01T21:17:39.691788.log
ls -l "$L" 2>/dev/null
grep -E 'VectorDaemon|VectorService|bridge|Bridge|monitor|Monitor|inject' "$L" 2>/dev/null | tail -20
echo '=== dmesg lspd ==='
dmesg 2>/dev/null | grep -iE 'lspd|vector' | tail -10
echo DONE