#!/system/bin/sh
echo "boot=$(cat /proc/sys/kernel/random/boot_id)"
echo "up=$(cut -d" " -f1 /proc/uptime)"
ZY=$(pidof zygote64)
SS=$(pidof system_server)
echo "zygote64=$ZY"
echo "ss=$SS"
echo "lspd=$(pidof lspd)"
echo "zn=$(ps -A | grep -c "[z]n-daemon")"
for p in $ZY; do echo "zyg_$p libz=$(grep -c libzygisk /proc/$p/maps 2>/dev/null)"; done
for p in $SS; do echo "ss_$p libz=$(grep -c libzygisk /proc/$p/maps 2>/dev/null) vec=$(grep -c vector /proc/$p/maps 2>/dev/null)"; done
/data/adb/lspd/cli status 2>&1 | head -3