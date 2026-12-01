#!/system/bin/sh
LOG=/data/local/tmp/ab.out
exec > $LOG 2>&1
echo "=== AB start $(date) ==="
echo "before: zygote64=$(pidof zygote64) ss=$(pidof system_server) lspd=$(pidof lspd) zn=$(ps -A | grep -c '[z]n-daemon')"
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisksu && nohup sh ./post-fs-data.sh > /data/local/tmp/zn_b.log 2>&1 &'
i=0; while [ $i -lt 30 ]; do i=$((i+1)); if [ "$(ps -A | grep -c '[z]n-daemon')" -gt 0 ]; then echo "zn ready ${i}s"; break; fi; sleep 1; done
sleep 5
runcon u:r:system_server:s0 sh -c 'nohup unshare -m /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3 > /data/local/tmp/vec_b.log 2>&1 &'
i=0; while [ $i -lt 30 ]; do i=$((i+1)); if /data/adb/lspd/cli status 2>/dev/null | grep -q "Version Code"; then echo "lspd ready ${i}s"; break; fi; sleep 1; done
echo "lspd=$(pidof lspd)"
sleep 2
echo "killing zygote64=$(pidof zygote64)"
kill -9 $(pidof zygote64)
echo "killed; waiting 25s"
sleep 25
echo "after: zygote64=$(pidof zygote64) ss=$(pidof system_server) lspd=$(pidof lspd) zn=$(ps -A | grep -c '[z]n-daemon')"
echo "=== AB done $(date) ==="