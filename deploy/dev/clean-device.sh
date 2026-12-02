#!/system/bin/sh
rm -rf /data/adb/modules /data/adb/modules_update /data/adb/ksud /data/adb/ksu /data/adb/lspd /data/adb/zygisksu /data/adb/metamodule /data/adb/service.d /data/adb/post-fs-data.d /data/adb/adb_data
rm -rf /data/local/tmp/*
rm -rf /sdcard/Android/data/com.ne5s.toolbox
echo '--- /data/adb ---'; ls -la /data/adb
echo '--- tmp count ---'; ls /data/local/tmp | wc -l