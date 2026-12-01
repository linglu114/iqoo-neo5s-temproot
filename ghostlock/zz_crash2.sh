#!/system/bin/sh
cat /data/adb/lspd/log/daemon_crash_2026-12-01T20:31:07.064922.log
echo '=== last crash files ==='
ls -t /data/adb/lspd/log/daemon*crash* 2>/dev/null | head -3