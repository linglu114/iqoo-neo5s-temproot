#!/system/bin/sh
LOG=/data/local/tmp/round4.out
exec > "$LOG" 2>&1
BOOT0=$(cat /proc/sys/kernel/random/boot_id)
echo "=== round4 start $(date) boot=${BOOT0%%-*} ==="

zyg_libz() { Z=$(pidof zygote64); grep -c libzygisk /proc/$Z/maps 2>/dev/null || echo 0; }
ss_libz() { S=$(pidof system_server); grep -c libzygisk /proc/$S/maps 2>/dev/null || echo 0; }
ss_vec() { S=$(pidof system_server); grep vector /proc/$S/maps 2>/dev/null | grep -v -e 'org.matrix.vector.manager' -e 'InternalMmapVector' | wc -l; }

if [ -z "$(pidof lspd)" ]; then
  echo "start lspd..."
  runcon u:r:system_server:s0 sh -c 'nohup unshare -m /system/bin/app_process -Djava.class.path=/data/adb/modules/zygisk_vector/daemon.apk /system/bin --nice-name=lspd org.matrix.vector.daemon.VectorDaemon --system-server-max-retry=3 >/data/local/tmp/lspd4.log 2>&1 &'
  i=0
  while [ $i -lt 40 ]; do
    [ -n "$(pidof lspd)" ] && break
    sleep 1; i=$((i+1))
  done
fi
echo "lspd=$(pidof lspd) zn=$(ps -A | grep -c '[z]n-daemon')"

i=0; SS0=$(pidof system_server)
while [ $i -lt 40 ]; do
  sleep 3; i=$((i+1))
  SSN=$(pidof system_server)
  if [ "$SSN" != "$SS0" ]; then SS0=$SSN; i=0; echo "ss rebuilt -> $SSN"; fi
done
echo "ss stable $(pidof system_server)"

round=1
while [ $round -le 3 ]; do
  B=$(cat /proc/sys/kernel/random/boot_id)
  if [ "$B" != "$BOOT0" ]; then echo "!! REBOOTED before round $round"; break; fi
  Z=$(pidof zygote64)
  echo "--- round $round: kill zygote=$Z ---"
  for p in $Z; do kill -9 "$p" 2>/dev/null; done
  sleep 50
  B2=$(cat /proc/sys/kernel/random/boot_id)
  if [ "$B2" != "$BOOT0" ]; then echo "!! REBOOTED after kill"; break; fi
  ZL=$(grep -c libzygisk /proc/$(pidof zygote64)/maps 2>/dev/null || echo 0)
  SL=$(grep -c libzygisk /proc/$(pidof system_server)/maps 2>/dev/null || echo 0)
  SV=$(grep vector /proc/$(pidof system_server)/maps 2>/dev/null | grep -v -e 'org.matrix.vector.manager' -e 'InternalMmapVector' | wc -l)
  echo "round $round: zygote64=$(pidof zygote64) zyg_libz=$ZL ss=$(pidof system_server) ss_libz=$SL ss_vec=$SV"
  if [ "$ZL" -ge 1 ]; then
    echo "ZYGOTE OK at round $round"
    if [ "$SL" -eq 0 ]; then
      echo "ss 无 libz，kill ss 重建"
      for p in $(pidof system_server); do kill -9 "$p" 2>/dev/null; done
      sleep 50
      SL2=$(grep -c libzygisk /proc/$(pidof system_server)/maps 2>/dev/null || echo 0)
      SV2=$(grep vector /proc/$(pidof system_server)/maps 2>/dev/null | grep -v -e 'org.matrix.vector.manager' -e 'InternalMmapVector' | wc -l)
      echo "after ss kill: ss=$(pidof system_server) ss_libz=$SL2 ss_vec=$SV2"
    fi
    break
  fi
  round=$((round+1))
done

echo "=== FINAL ==="
echo "boot=$(cut -c1-8 /proc/sys/kernel/random/boot_id)"
echo "zygote64=$(pidof zygote64) zyg_libz=$(grep -c libzygisk /proc/$(pidof zygote64)/maps 2>/dev/null || echo 0)"
echo "ss=$(pidof system_server) ss_libz=$(grep -c libzygisk /proc/$(pidof system_server)/maps 2>/dev/null || echo 0) ss_vec=$(grep vector /proc/$(pidof system_server)/maps 2>/dev/null | grep -v -e 'org.matrix.vector.manager' -e 'InternalMmapVector' | wc -l)"
echo "lspd=$(pidof lspd) zn=$(ps -A | grep -c '[z]n-daemon')"
/data/adb/lspd/cli status 2>&1 | head -4
znctl status 2>&1 | grep -E "zygote_states|inject_state|hook_mode|memory_type"
echo "=== round4 done ==="
