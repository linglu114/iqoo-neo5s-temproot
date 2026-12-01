#!/system/bin/sh
echo "--- .magic ---"
cat /data/adb/zygisksu/.magic; echo; od -A d -t x1 /data/adb/zygisksu/.magic | head -8
echo "--- znctl status ---"
/data/adb/ksu/bin/znctl status 2>&1 | head -30
echo "--- znctl dump-zn ---"
/data/adb/ksu/bin/znctl dump-zn 2>&1 | head -40
