#!/system/bin/sh
echo ===ACTION===; cat /data/adb/modules/zygisksu/action.sh
echo ===EMU===; cat /data/adb/modules/zygisksu/emulated-soft-reboot.sh
echo ===CLEAN===; cat /data/adb/modules/zygisksu/cleanup.sh
echo ===SEP===; cat /data/adb/modules/zygisksu/sepolicy.rule
echo ===BIN===; ls -l /data/adb/modules/zygisksu/bin
echo ===ZNCTL===; ls -l /data/adb/ksu/bin 2>&1; which znctl 2>&1