#!/system/bin/sh
# 段 B：起 lspd → 等 system_server 崩溃重建并稳定 → kill zygote64
# 顺序理由（01:48 成功路径）：lspd 先占 serial，当前 system_server 会崩一次；
# 新 system_server 从 lspd 拿 serial 并稳定后，再重启 zygote，让新 zygote 带 libzygisk。
LOG=/data/local/tmp/killz.out
exec > "$LOG" 2>&1
echo "=== KILL-Z start $(date) ==="
echo "who=$(id)"
echo "before: ss=$(pidof system_server) zygote64=$(pidof zygote64) lspd=$(pidof lspd) zn=$(ps -A | grep -c '[z]n-daemon')"
if [ "$(ps -A | grep -c '[z]n-daemon')" -lt 1 ]; then echo "ABORT=1  zn-daemon 未运行，先跑段 A"; exit 2; fi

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

# 等 system_server 崩溃重建后稳定：连续 3 次采样 pid 不变才算稳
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
    if [ "$STABLE" -ge 3 ]; then echo "ss 稳定 ${NOW}"; break; fi
  fi
done
echo "ss_stable=$OLD lspd=$(pidof lspd) zn=$(ps -A | grep -c '[z]n-daemon')"

ZYS=$(pidof zygote64)
if [ -z "$ZYS" ]; then echo "ABORT=1  zygote64 未找到"; exit 3; fi
echo "killing zygote64=[$ZYS]"
# pidof 可能返回多个 PID（ss 重建期间会出现重叠实例），必须逐个 kill；
# 早期写成 kill -9 "$ZY" 会因 "arguments must be jobs or process IDs" 一个都杀不掉
for p in $ZYS; do kill -9 "$p" 2>/dev/null && echo "killed $p"; done
echo "sent SIGKILL, 等待 50s"
sleep 45
echo "after: ss=$(pidof system_server) zygote64=$(pidof zygote64) lspd=$(pidof lspd) zn=$(ps -A | grep -c '[z]n-daemon')"
SS=$(pidof system_server)
if [ -n "$SS" ]; then
  echo "ss_libzygisk=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)"
  echo "ss_vector=$(grep -c vector /proc/$SS/maps 2>/dev/null)"
fi
echo "=== KILL-Z done $(date) ==="