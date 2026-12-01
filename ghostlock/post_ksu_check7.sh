#!/system/bin/sh
echo "=== POST v59 start ==="
chmod 755 /data/local/tmp/kstest /data/local/tmp/absmod 2>/dev/null
getenforce
echo "--- absmod (allow_shell=1) ---"
/data/local/tmp/absmod /data/local/tmp/kernelsu_dev.ko "allow_shell=1" > /data/local/absmod_probe.out 2>&1
echo "absmod rc=$?"
tail -3 /data/local/absmod_probe.out
echo "--- modules ---"
cat /proc/modules | grep -i kernel
echo "--- install ksud ---"
mkdir -p /data/adb
cp /data/local/tmp/ksud /data/adb/ksud
chmod 755 /data/adb/ksud
ls -l /data/adb/ksud
echo "--- kstest ---"
/data/local/tmp/kstest > /data/local/kstest.out 2>&1
echo "kstest rc=$?"
cat /data/local/kstest.out
echo "--- dmesg ksu ---"
dmesg 2>&1 | grep -iE "kernelsu|ksu" | tail -20
chmod 644 /data/local/kstest.out /data/local/absmod_probe.out 2>/dev/null
echo "--- launch manager ---"
am force-stop com.rifsxd.ksunext 2>&1
am start -n com.rifsxd.ksunext/.MainActivity 2>&1
sleep 10
screencap -p /data/local/tmp/ksu_ui.png 2>&1
ls -l /data/local/tmp/ksu_ui.png
chmod 644 /data/local/tmp/ksu_ui.png
echo "=== POST DONE ==="
sync
cat /proc/modules | grep -c kernelsu
