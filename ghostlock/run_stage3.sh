#!/bin/bash
export MSYS_NO_PATHCONV=1
ADB="D:/Data/SDK/Android/platform-tools/adb.exe"
FB="D:/Data/SDK/Android/platform-tools/fastboot.exe"
W="D:/Data/Work/Project/IQOO-Neo5S/ghostlock"
cd "$W" || exit 1
echo "=== reboot $(date) ==="
"$ADB" reboot
sleep 45
"$ADB" wait-for-device
for i in $(seq 1 60); do
  B=$("$ADB" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')
  [ "$B" = "1" ] && { echo "booted iter=$i"; break; }
  sleep 3
done
for i in $(seq 1 40); do
  L=$("$ADB" shell cat /proc/loadavg 2>/dev/null | awk '{print int($1)}')
  echo "load iter $i = $L"
  if [ -n "$L" ] && [ "$L" -lt 10 ]; then echo "LOAD OK"; break; fi
  sleep 5
done
"$ADB" push build/perfips /data/local/tmp/perfips 2>&1
"$ADB" shell 'chmod 755 /data/local/tmp/perfips; rm -f /data/local/tmp/ips5.txt; /data/local/tmp/perfips 15 173 > /data/local/tmp/ips5.txt'
"$ADB" pull /data/local/tmp/ips5.txt "$W/ips5.txt" 2>&1 | tail -1
SLIDE=$(python "$W/slide_neo5s.py" "$W/ips5.txt" 2>&1 | tail -1)
echo "SLIDE_RESULT: $SLIDE"
S=$(echo "$SLIDE" | grep -oE 'SLIDE [0-9a-f]+' | awk '{print $2}')
echo "S=$S"
if [ -z "$S" ]; then echo "NO SLIDE, abort"; exit 2; fi
"$ADB" push build/prbin /data/local/tmp/pr 2>&1
"$ADB" push blwrite.sh /data/local/tmp/blwrite.sh 2>&1
"$ADB" shell "chmod 755 /data/local/tmp/pr /data/local/tmp/blwrite.sh; rm -f /data/local/tmp/pr.log /data/local/tmp/blwrite.log; date; /data/local/tmp/pr $S hammer hijack shape2 sen victim shell ph2=0 ncopy5 shots=25 maxr=8 nph=7 rounds=200 wcpu=6 mcpu=0 kids post=/data/local/tmp/blwrite.sh"
echo "PR RC=$?"
"$ADB" wait-for-device
sleep 5
"$ADB" shell 'cat /proc/uptime; echo "---blwrite---"; cat /data/local/tmp/blwrite.log 2>&1; echo "---tail---"; tail -8 /data/local/tmp/pr.log' 2>&1
"$ADB" pull /data/local/tmp/devinfo_after.bin "$W/devinfo_after.bin" 2>&1 | tail -1
echo "=== reboot to bootloader ==="
"$ADB" reboot bootloader
sleep 8
for i in $(seq 1 10); do
  U=$("$FB" getvar unlocked 2>&1 | tr -d '\r')
  echo "fastboot attempt $i: $U"
  echo "$U" | grep -qi "unlocked" && break
  sleep 3
done
"$FB" oem device-info 2>&1 | tr -d '\r'
"$FB" getvar all 2>&1 | tr -d '\r' | grep -iE "unlocked|secure|locked|state" | head -20
echo "=== reboot back ==="
"$FB" reboot 2>&1 || "$FB" reboot-bootloader 2>&1
echo "done $(date)"
