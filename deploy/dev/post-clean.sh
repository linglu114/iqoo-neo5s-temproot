#!/system/bin/sh
# 只在打靶拿到 root 后运行：清掉上一轮 PC 流程装的一切，不装任何模块
OUT=/data/local/tmp/clean_after.txt
{ echo '=== before ==='; ls -la /data/adb; } > "$OUT" 2>&1
rm -rf /data/adb/modules /data/adb/modules_update /data/adb/ksud /data/adb/ksu \
       /data/adb/lspd /data/adb/zygisksu /data/adb/metamodule /data/adb/service.d \
       /data/adb/post-fs-data.d /data/adb/adb_data
{ echo '=== after ==='; ls -la /data/adb; echo CLEAN_DONE; } >> "$OUT" 2>&1