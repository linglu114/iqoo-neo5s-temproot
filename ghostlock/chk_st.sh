#!/system/bin/sh
echo '--- state ---'
uptime
getprop sys.boot_completed
pidof zygote64 zygote system_server lspd 2>/dev/null
echo '--- lspd dir ---'
ls -la /data/adb/lspd/ 2>/dev/null
echo '--- sockets ---'
ls -la /data/adb/lspd/*sock* /data/adb/lspd/*monitor* /data/adb/lspd/zn_monitor 2>/dev/null
echo '--- znctl ---'
/data/adb/modules/zygisksu/bin/zygiskd status 2>/dev/null | head -20
echo DONE