#!/system/bin/sh
echo '=== logcat LSPosed ==='
logcat -d -t 500 2>/dev/null | grep -iE 'lspd|LSPosed|app_process|artd' | tail -25
echo '=== lspd log dir ==='
ls -lt /data/adb/lspd/log/ 2>/dev/null | head -5
echo '=== tombstones ==='
ls -lt /data/tombstones/ 2>/dev/null | head -3
echo DONE