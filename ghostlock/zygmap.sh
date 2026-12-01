#!/system/bin/sh
P=$(pidof zygote64)
echo "pid=$P"
echo "cmdline=$(tr '\0' ' ' < /proc/$P/cmdline)"
echo "--- maps zygisk/zn ---"
grep -iE "zygisk|libzn|zn_loader" /proc/$P/maps | head -10
echo "--- maps count ---"
echo "total=$(wc -l < /proc/$P/maps)"
echo "--- ns ---"
ls -l /proc/$P/ns/mnt /proc/$P/ns/net 2>&1
echo "--- nsdaemon of zygote ---"
for d in $(ps -A -o pid,args 2>/dev/null | grep "zn-nsdaemon-zygote" | awk "{print \$1}"); do echo "nsd=$d"; tr '\0' ' ' < /proc/$d/cmdline 2>/dev/null; echo; done