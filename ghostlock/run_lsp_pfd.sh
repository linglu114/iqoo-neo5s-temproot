#!/system/bin/sh
nohup sh /data/adb/modules/zygisk_lsposed/post-fs-data.sh > /data/local/tmp/lsp_pfd.log 2>&1 &
sleep 5
echo ===PS===; ps -A -o PID,NAME 2>/dev/null | grep -i -E 'zn-daemon|lspd|zygisk'
echo ===LOG===; cat /data/local/tmp/lsp_pfd.log 2>&1 | head -20
echo ===DMESG===; dmesg | grep -i -E 'lspd|lsposed' | tail -8
echo ===DATA===; ls -l /data/adb/lspd 2>&1 | head -10