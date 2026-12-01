#!/system/bin/sh
echo "=== .magic ==="
ls -lZ /data/adb/zygisksu/.magic 2>/dev/null
echo "content=[$(cat /data/adb/zygisksu/.magic 2>/dev/null)]"
echo "=== zygisksu dir ==="
ls -lZ /data/adb/zygisksu/ 2>/dev/null | head -8
echo "=== sockets ==="
grep -i "zn_" /proc/net/unix 2>/dev/null | head -10
echo "=== daemon fds ==="
D=$(pidof zn-daemon)
echo "daemon=$D"
ls -l /proc/$D/fd 2>/dev/null | grep -c socket
ls -l /proc/$D/fd 2>/dev/null | grep socket | head -6
