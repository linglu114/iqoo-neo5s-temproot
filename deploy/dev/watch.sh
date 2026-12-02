#!/bin/bash
ADB="D:/Data/SDK/Android/platform-tools/adb.exe"
mkdir -p /d/Data/Work/Project/IQOO-Neo5S/deploy/.work
LOG=/d/Data/Work/Project/IQOO-Neo5S/deploy/.work/watch.log
: > "$LOG"
"$ADB" reboot >/dev/null 2>&1
sleep 10
# 等设备回来
for i in $(seq 1 60); do
  st=$("$ADB" get-state 2>/dev/null | tr -d '\r')
  bc=$("$ADB" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')
  if [ "$st" = device ] && [ "$bc" = 1 ]; then echo BOOTED i=$i; break; fi
  sleep 5
done
"$ADB" shell 'echo boot=$(cat /proc/sys/kernel/random/boot_id) ksu=$(grep -c kernelsu /proc/modules) en=$(getenforce)'
echo "=== watcher start $(date +%H:%M:%S) ===" >> "$LOG"
END=$((SECONDS+1200))
while [ $SECONDS -lt $END ]; do
  line=$("$ADB" shell 'echo "$(cat /proc/sys/kernel/random/boot_id) ss=$(pidof system_server) zy=$(pidof zygote64)"' 2>/dev/null | tr -d '\r')
  if [ -z "$line" ]; then line=OFFLINE; fi
  echo "$(date +%H:%M:%S) $line" >> "$LOG"
  sleep 2
done
echo "=== watcher end ===" >> "$LOG"