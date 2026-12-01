#!/bin/bash
# 生产版全流程 v2：reboot → 打靶 → fixuts → kernelsu → zygiskd(重扫) → Vector daemon → 软重启
export MSYS_NO_PATHCONV=1
ADB="D:/Data/SDK/Android/platform-tools/adb.exe"
W="D:/Data/Work/Project/IQOO-Neo5S/ghostlock"
cd "$W" || exit 1
LOG=run_prod2_$(date +%H%M).log
exec > "$LOG" 2>&1
echo "=== PROD2 start $(date) ==="
"$ADB" reboot
sleep 45
for i in $(seq 1 60); do
  B=$("$ADB" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')
  [ "$B" = "1" ] && { echo "booted@$i"; break; }
  sleep 3
done
for i in $(seq 1 30); do
  L=$("$ADB" shell cat /proc/loadavg 2>/dev/null | awk '{print int($1)}')
  echo "load=$L"
  if [ -n "$L" ] && [ "$L" -lt 8 ]; then break; fi
  if [ "$i" -ge 20 ]; then echo "LOAD TIMEOUT go anyway"; break; fi
  sleep 5
done
"$ADB" push ../ksu-build/kernelsu_prod.ko /data/local/tmp/kernelsu_prod.ko
"$ADB" push ../ksu-build/fixuts_dev.ko /data/local/tmp/fixuts_dev.ko
"$ADB" push post_prod2.sh /data/local/tmp/post_prod2.sh
"$ADB" push build/kstest /data/local/tmp/kstest
"$ADB" push chk_final2.sh /data/local/tmp/chk_final2.sh
"$ADB" push chk_module_inject.sh /data/local/tmp/chk_mi.sh
"$ADB" shell 'chmod 755 /data/local/tmp/post_prod2.sh /data/local/tmp/kstest /data/local/tmp/chk_final2.sh /data/local/tmp/chk_mi.sh; ls -l /data/local/tmp/kernelsu_prod.ko /data/local/tmp/absmod'
"$ADB" push build/perfips /data/local/tmp/perfips
"$ADB" shell 'chmod 755 /data/local/tmp/perfips; rm -f /data/local/tmp/ips.txt; /data/local/tmp/perfips 15 173 > /data/local/tmp/ips.txt'
"$ADB" pull /data/local/tmp/ips.txt "$W/ipsprod2.txt" 2>&1 | tail -1
SLIDE=$(python "$W/slide_neo5s.py" "$W/ipsprod2.txt" 2>&1 | tail -1)
echo "SLIDE_RESULT: $SLIDE"
S=$(echo "$SLIDE" | grep -oE 'SLIDE [0-9a-f]+' | awk '{print $2}')
echo "S=$S"
if [ -z "$S" ]; then echo "NO SLIDE abort"; exit 2; fi
"$ADB" push build/prbin /data/local/tmp/pr
"$ADB" shell "chmod 755 /data/local/tmp/pr; rm -f /data/local/tmp/pr.log; /data/local/tmp/pr $S hammer hijack shape2 sen victim shell ph2=0 ncopy5 shots=25 maxr=8 nph=7 rounds=200 wcpu=6 mcpu=0 kids post=/data/local/tmp/post_prod2.sh"
echo "PR RC=$?"
echo "=== PR TAIL ==="
"$ADB" shell 'tail -18 /data/local/tmp/pr.log' 2>&1
echo "=== POST OUT ==="
"$ADB" shell 'cat /data/local/tmp/post_prod2.out 2>&1 | tail -40' 2>&1
echo "=== WAIT REBOOT ==="
for i in $(seq 1 50); do
  sleep 5
  SS=$("$ADB" shell pidof system_server 2>/dev/null | tr -d '\r')
  LSPD=$("$ADB" shell pidof lspd 2>/dev/null | tr -d '\r')
  ZD=$("$ADB" shell 'pidof zn-daemon 2>/dev/null || pidof zygiskd64 2>/dev/null' | tr -d '\r')
  echo "iter=$i ss=$SS lspd=$LSPD zn=$ZD"
  if [ -n "$SS" ] && [ -n "$LSPD" ] && [ -n "$ZD" ] && [ "$i" -ge 14 ]; then break; fi
done
echo "=== FINAL ==="
"$ADB" shell su -c 'sh /data/local/tmp/chk_final2.sh' 2>&1
echo "=== MODULE INJECT ==="
"$ADB" shell su -c 'sh /data/local/tmp/chk_mi.sh' 2>&1
echo "done $(date)"