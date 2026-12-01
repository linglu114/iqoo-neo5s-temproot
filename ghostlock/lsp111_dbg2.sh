#!/system/bin/sh
echo '=== test cd + exec under runcon ==='
runcon u:r:system_server:s0 /system/bin/sh -c 'cd /data/adb/modules/zygisk_lsposed && pwd && ls -l daemon lspd framework/lspd.dex && echo CD_OK' 2>&1
echo '=== test daemon head ==='
head -8 /data/adb/modules/zygisk_lsposed/daemon
echo '=== direct sh daemon (no runcon) 6s ==='
cd /data/adb/modules/zygisk_lsposed && timeout 6 sh ./daemon --system-server-max-retry=1 2>&1 | head -20; echo "RC=$?"
echo DONE