#!/system/bin/sh
# 段 B 修复版：起 lspd（若未起）→ 等 ss 稳定 → kill 全部 zygote64 → 检查注入
LOG=/data/local/tmp/killz2.out
exec > "$LOG" 2>&1
echo "=== KILL-Z2 start $(date) ==="
echo "who=$(id)"
echo "before: ss=$(pidof system_server) zygote64=$(pidof zygote64) lspd=$(pidof lspd) zn=$(ps -A | grep -c '[z]n-daemon')"
if [ "$(ps -A | grep -c '[z]n-daemon')" -lt 1 ]; then echo "ABORT=1 zn-daemon 未运行"; exit 2; fi
if [ -z "$(pidof lspd)" ]; then
  echo "起 lspd"
  runcon u:r:system_server:s0 sh -c 'nohup unshare -m /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3 > /data/local/tmp/vec_b.log 2>&1 &'
  i=0
  while [ $i -lt 40 ]; do
    i=$((i+1))
    if /data/adb/lspd/cli status 2>/dev/null | grep -q "Version Code"; then echo "lspd ready ${i}s"; break; fi
    sleep 1
  done
fi
echo "lspd=$(pidof lspd)"
OLD=$(pidof system_server)
echo "ss_before=$OLD"
STABLE=0
i=0
while [ $i -lt 60 ]; do
  i=$((i+1))
  sleep 3
  NOW=$(pidof system_server)
  if [ "$NOW" != "$OLD" ]; then
    echo "ss 重建: $OLD -> $NOW (${i}x3s)"
    OLD=$NOW
    STABLE=0
  else
    STABLE=$((STABLE+1))
    if [ "$STABLE" -ge 3 ]; then echo "ss 稳定 $NOW"; break; fi
  fi
done
echo "ss_stable=$OLD lspd=$(pidof lspd) zn=$(ps -A | grep -c '[z]n-daemon')"
ZYS=$(pidof zygote64)
if [ -z "$ZYS" ]; then echo "ABORT=1 zygote64 未找到"; exit 3; fi
echo "killing zygote64=[$ZYS]"
for p in $ZYS; do kill -9 "$p" 2>/dev/null && echo "killed $p"; done
echo "sent SIGKILL, 等待 50s"
sleep 50
SS=$(pidof system_server)
ZY=$(pidof zygote64)
echo "after: ss=$SS zygote64=$ZY lspd=$(pidof lspd) zn=$(ps -A | grep -c '[z]n-daemon')"
if [ -n "$SS" ]; then
  echo "ss_libzygisk=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)"
  echo "ss_vector=$(grep vector /proc/$SS/maps 2>/dev/null | grep -v -e 'org.matrix.vector.manager' -e 'InternalMmapVector' | wc -l)"
fi
if [ -n "$ZY" ]; then
  echo "zy_libzygisk=$(grep -c libzygisk /proc/$ZY/maps 2>/dev/null)"
fi
echo "=== KILL-Z2 done $(date) ==="
