#!/system/bin/sh
echo "=== zygisk_vector/daemon ==="
cat /data/adb/modules/zygisk_vector/daemon
echo "=== zygisk_vector/service.sh ==="
cat /data/adb/modules/zygisk_vector/service.sh
echo "=== zygisk_vector/cli ==="
cat /data/adb/modules/zygisk_vector/cli
echo "=== zygisk_vector/zygisk ==="
ls -la /data/adb/modules/zygisk_vector/zygisk 2>&1
echo "=== zygisksu/post-fs-data.sh ==="
cat /data/adb/modules/zygisksu/post-fs-data.sh
echo "=== zygisksu/service.sh ==="
cat /data/adb/modules/zygisksu/service.sh
echo "=== modules_info ==="
cat /data/adb/zygisksu/modules_info
echo "=== module.prop ==="
cat /data/adb/modules/zygisksu/module.prop
echo "=== znctx hex ==="
od -A x -t x1z /data/adb/zygisksu/znctx | head -8
echo "=== DONE3 ==="
