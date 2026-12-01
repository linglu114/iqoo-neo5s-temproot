#!/system/bin/sh
exec 2>&1
echo "=== fix2 $(date) ==="
echo "pidof_lspd=$(pidof lspd)"
for p in $(pidof lspd); do
  echo -n "kill $p comm="; cat /proc/$p/comm 2>/dev/null
  kill -9 "$p" 2>/dev/null
done
sleep 3
echo "after=$(pidof lspd)"
echo "now_comm_check:"; for p in $(ps -A | awk '$NF=="lspd"{print $2}'); do echo -n "  $p "; cat /proc/$p/comm 2>/dev/null; done
echo "=== done"
