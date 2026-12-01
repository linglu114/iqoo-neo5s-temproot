#!/system/bin/sh
echo ===LOG_FILES===
ls -t /data/adb/lspd/log/*.log
echo ===GREP===
grep -h -E 'VectorDaemon|VectorService|bridge|VectorDatabase' /data/adb/lspd/log/verbose_*.log 2>/dev/null | tail -30