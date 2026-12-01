#!/system/bin/sh
echo "=== zn_a.log ==="
cat /data/local/tmp/zn_a.log 2>&1
echo "=== vec_a.log ==="
cat /data/local/tmp/vec_a.log 2>&1
echo "=== zygisksu dir ==="
ls -la /data/adb/zygisksu 2>&1
echo "=== modules/zygisksu ==="
ls -la /data/adb/modules/zygisksu 2>&1
echo "=== modules/zygisk_vector ==="
ls -la /data/adb/modules/zygisk_vector 2>&1
echo "=== .magic ==="
cat /data/adb/zygisksu/.magic 2>&1; echo
echo "=== dump-zn ==="
/data/adb/ksu/bin/znctl dump-zn 2>&1 | head -80
echo "=== znctl status full ==="
/data/adb/ksu/bin/znctl status 2>&1
echo "=== DONE2 ==="
