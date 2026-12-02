#!/system/bin/sh
# 用当前 boot 的 root 就地清 /data/adb（ksud 最后删，删完 su 就失效，紧接着重启）
rm -rf /data/adb/modules /data/adb/modules_update /data/adb/lspd /data/adb/zygisksu \
       /data/adb/metamodule /data/adb/service.d /data/adb/post-fs-data.d /data/adb/ksu
rm -rf /data/local/tmp/*
rm -rf /sdcard/Android/data/com.ne5s.toolbox/files/*
echo '=== after dirs ==='; ls -la /data/adb
rm -f /data/adb/ksud
echo CLEAN2_DONE