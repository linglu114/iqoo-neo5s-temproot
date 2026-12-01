#!/system/bin/sh
# 延迟注入器：由段 A 用 setsid 启动，负责 kill zygote 之后的「等 nsdaemon → 起 lspd → 验证 specialize」
exec 2>&1
echo "=== injector start $(date) ==="
echo "cwd=$(pwd)"
echo "who=$(id)"

echo "--- 等 60s（新 zygote 的 nsdaemon 需要时间就绪）---"
sleep 60
echo "wake $(date)"

NSN=$(ps -A | grep -c '[z]n-nsdaemon')
echo "nsdaemon_n=$NSN"
if [ "$NSN" -lt 1 ]; then
  echo "ABORT: nsdaemon 不在，zygiskd 没起来（重跑段 A）"
  exit 2
fi

echo "--- 起 lspd（system_server 域 / 绝对路径 / late-inject 关）---"
runcon u:r:system_server:s0 sh -c 'cd /data/adb/modules/zygisk_vector && nohup /data/adb/modules/zygisk_vector/daemon --system-server-max-retry=3 >/dev/null 2>&1 &'
echo "lspd_launched=$(date)"

i=0
OK=0
SS=
SO=0
LZ=0
while [ $i -lt 45 ]; do
  i=$((i+1))
  sleep 2
  SS=$(ps -A -o PID,NAME | awk '$2=="system_server"{print $1}' | tail -1)
  [ -z "$SS" ] && { echo "  t=$((i*2))s ss=gone"; continue; }
  SO=$(grep -c 'zygisk_vector/zygisk' /proc/$SS/maps 2>/dev/null)
  LZ=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)
  if [ "${SO:-0}" -ge 3 ]; then
    echo "INJECT_OK ss=$SS so=$SO libz=$LZ after $((i*2))s"
    OK=1
    break
  fi
  echo "  t=$((i*2))s ss=$SS so=${SO:-0} libz=${LZ:-0}"
done
if [ "$OK" -eq 0 ]; then
  echo "INJECT_FAIL ss=$SS so=${SO:-0} libz=${LZ:-0}"
fi
echo "=== injector done $(date) ==="
