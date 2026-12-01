#!/system/bin/sh
L=$(ls -t /data/adb/lspd/log/daemon-*crash*.log 2>/dev/null | head -1)
echo "file=$L"
[ -n "$L" ] && head -80 "$L"
echo '=== kmsg tail ==='
tail -30 /data/adb/lspd/log/kmsg.log 2>/dev/null
echo '=== lspd_out ==='
cat /data/local/tmp/lspd_out.log