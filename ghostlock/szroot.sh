#!/system/bin/sh
APK=$(pm path moe.shizuku.privileged.api | sed 's/package://')
echo "APK=$APK"
echo "who=$(id)"
killall -9 shizuku_server 2>/dev/null
sleep 2
sh /sdcard/Android/data/moe.shizuku.privileged.api/start.sh "$APK"
sleep 3
echo '--- ps ---'
ps -A | grep shizuku