#!/system/bin/sh
echo ===LOGDIR===
ls -la /data/adb/lspd/log/ | tail -8
echo ===VERBOSE_TAIL===
tail -30 $(ls -t /data/adb/lspd/log/verbose_*.log 2>/dev/null | head -1) 2>&1
echo ===MODULES_TAIL===
tail -20 $(ls -t /data/adb/lspd/log/modules_*.log 2>/dev/null | head -1) 2>&1