#!/system/bin/sh
echo "=== module dir ==="
ls -laR /data/adb/modules/zygisk_vector 2>/dev/null | head -80
echo "=== module.prop ==="
cat /data/adb/modules/zygisk_vector/module.prop
echo "=== service.sh ==="
cat /data/adb/modules/zygisk_vector/service.sh 2>/dev/null
echo "=== post-fs-data.sh ==="
cat /data/adb/modules/zygisk_vector/post-fs-data.sh 2>/dev/null
echo "=== vector config dirs ==="
ls -la /data/adb/lspd /data/adb/lspd/config 2>/dev/null
