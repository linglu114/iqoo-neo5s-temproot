#!/system/bin/sh
SS=$(pidof system_server)
ZY=$(pidof zygote64)
echo "ss=$SS ppid=$(cut -d" " -f4 /proc/$SS/stat 2>/dev/null)"
echo "zy=$ZY"
echo "ss_age_s=$(( $(cut -d" " -f1 /proc/$SS/stat 2>/dev/null) / 100 ))"
for p in $SS; do echo "ss_$p libz=$(grep -c libzygisk /proc/$p/maps 2>/dev/null) vec=$(grep -c vector /proc/$p/maps 2>/dev/null)"; done
echo "--- all apps with libzygisk ---"
for p in $(ls /proc | grep -E "^[0-9]+$"); do c=$(grep -c libzygisk /proc/$p/maps 2>/dev/null); [ "$c" -gt 0 ] 2>/dev/null && echo "$p $(tr \"\0\" \" \" < /proc/$p/cmdline | cut -c1-40) libz=$c"; done | head -12