#!/system/bin/sh
echo "uptime=$(uptime)"
echo '--- lspd proc ---'
ps -A -o PID,PPID,NAME,ELAPSED 2>/dev/null | grep -i lspd
echo '--- lsp111e.log ---'
tail -10 /data/local/tmp/lsp111e.log 2>/dev/null
echo '--- logcat LSPosed tail 25 ---'
logcat -d 2>/dev/null | grep -E 'LSPosed' | tail -25
echo '--- module dir cwd check ---'
ls /data/adb/modules/zygisk_lsposed/framework/
echo '--- getenforce / modules ---'
getenforce
cat /proc/modules | grep -i kernelsu
echo DONE