#!/system/bin/sh
echo ===LSPD_DIR===
ls -la /data/adb/lspd/ 2>&1
echo ===LOCK===
ls -la /data/adb/lspd/lock 2>&1
echo ===TRY_OPEN===
sh -c 'echo test > /data/adb/lspd/lock' 2>&1 && echo WRITE_OK || echo WRITE_FAIL
echo ===SELINUX===
getenforce
echo ===AVC===
dmesg | grep -i -E 'avc.*(lspd|vectord)' | tail -5