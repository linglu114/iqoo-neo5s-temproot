#!/system/bin/sh
echo ===BIN===; ls -l /data/adb/modules/zygisksu/bin
echo ===ZNCTL===; ls -l /data/adb/ksu/bin 2>&1
echo ===HELP===; /data/adb/modules/zygisksu/bin/zygiskd 2>&1 | head -30
echo ===STATUS===; /data/adb/modules/zygisksu/bin/zygiskd status 2>&1 | head -20