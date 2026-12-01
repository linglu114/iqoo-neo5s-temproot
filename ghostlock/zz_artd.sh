#!/system/bin/sh
echo '=== artd state ==='
getprop init.svc.artd; ps -A -o PID,NAME | grep -i artd
echo '=== artd files ==='
ls -l /apex/com.android.art/bin/artd 2>&1
echo '=== lspd help ==='
cd /data/adb/modules/zygisk_lsposed && ./lspd --help 2>&1 | head -30
echo '=== lspd strings main args ==='
echo done