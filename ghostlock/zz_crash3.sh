#!/system/bin/sh
echo '=== crash file head ==='
head -40 /data/adb/lspd/log/daemon-5355-crash-2026-12-01T20:37:40+08:00.log 2>/dev/null
echo '=== grep exception ==='
grep -iE 'exception|fatal|abort|Check failed|artd|SystemProperties' /data/adb/lspd/log/daemon-5355-crash-2026-12-01T20:37:40+08:00.log 2>/dev/null | head -20
echo '=== full lspd_new.log ==='
cat /data/local/tmp/lspd_new.log