#!/system/bin/sh
echo "enforce_file=$(cat /sys/fs/selinux/enforce 2>/dev/null)"
echo "getenforce=$(getenforce)"
echo '--- avc service_manager ---'
logcat -d 2>/dev/null | grep -i 'avc' | grep -iE 'service_manager|service' | tail -20
echo '--- avc shell add ---'
logcat -d 2>/dev/null | grep -i 'avc' | tail -25
echo DONE