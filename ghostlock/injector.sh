#!/system/bin/sh
# 延迟注入器：由段 A 用 setsid 启动，负责 kill zygote 之后的「等 nsdaemon → 起 lspd → 验证 specialize」
# 末尾用 root 跑 chk3.sh，把自检结果落到 App 的 external files 目录，段 B 只读文件、不依赖 Shizuku
exec 2>&1
echo "=== injector start $(date) ==="
echo "cwd=$(pwd)"
echo "who=$(id)"

OUTDIR=/sdcard/Android/data/com.ne5s.toolbox/files
OUT=$OUTDIR/inject_result.txt

echo "--- 等 60s（新 zygote 的 nsdaemon 需要时间就绪）---"
sleep 60
echo "wake $(date)"

NSN=$(ps -A | grep -c '[z]n-nsdaemon')
echo "nsdaemon_n=$NSN"
if [ "$NSN" -lt 1 ]; then
  echo "ABORT: nsdaemon 不在，zygiskd 没起来（重跑段 A）"
  { echo "abort=nsdaemon_not_ready"; echo "ts=$(date)"; } > "$OUT" 2>/dev/null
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

# ---- 关键：用 root 做自检并把结果落盘给 App（段 B 只读文件，不需要 Shizuku）----
echo "--- 自检（root 跑 chk3，结果落盘）---"
sleep 3
mkdir -p "$OUTDIR" 2>/dev/null
su -c "sh /data/local/tmp/chk3.sh" > "$OUT" 2>&1
RC=$?
BYTES=$(wc -c < "$OUT" 2>/dev/null)
echo "selfcheck_rc=$RC out=$OUT bytes=$BYTES"

echo "=== injector done $(date) ==="
