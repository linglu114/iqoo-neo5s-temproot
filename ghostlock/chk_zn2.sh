#!/system/bin/sh
echo ===PS===; ps -A -o PID,NAME 2>/dev/null | grep -i -E 'zn|zygisk' 
echo ===CTX===; cat /data/adb/zygisksu/znctx; echo; cat /data/adb/zygisksu/modules_info; echo; cat /data/adb/zygisksu/memory_type
echo ===ZYD===; ls -l /data/adb/modules/zygisksu/bin /data/adb/modules/zygisksu/lib64