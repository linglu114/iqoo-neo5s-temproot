#!/system/bin/sh
SS=$(pidof system_server)
ZY=$(pidof zygote64)
echo "ss=$SS ppid=$(cut -d' ' -f4 /proc/$SS/stat 2>/dev/null)"
echo "zy=$ZY ppid=$(cut -d' ' -f4 /proc/$ZY/stat 2>/dev/null)"
echo "zy_cmd=$(tr '\0' ' ' < /proc/$ZY/cmdline 2>/dev/null)"
echo "zy_libz=$(grep -c libzygisk /proc/$ZY/maps 2>/dev/null)"
echo "ss_libz=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)"
echo "--- zy maps zygisk ---"
grep -i zygisk /proc/$ZY/maps 2>/dev/null | head -4
echo "--- ss maps zygisk ---"
grep -i zygisk /proc/$SS/maps 2>/dev/null | head -4
echo "--- zn procs ---"
ps -AZ 2>/dev/null | grep -E "zn-|zygiskd" | head -8
echo "--- znctl dump ---"
znctl dump-zn 2>&1 | head -25
