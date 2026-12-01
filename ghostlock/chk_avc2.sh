#!/system/bin/sh
echo '--- logcat around 21:03:30 ---'
logcat -d -v time 2>/dev/null | grep -E '21:03:2[0-9]|21:03:3[0-9]' | grep -viE 'ModuleViewModel|KernelSU Next|ksud' | head -40
echo '--- dmesg avc ---'
dmesg 2>/dev/null | grep -i avc | grep -i 'system_server\|shell\|lspd' | tail -10
echo '--- selinux modes ---'
cat /sys/fs/selinux/mls 2>/dev/null; cat /sys/fs/selinux/policyvers 2>/dev/null
echo DONE