#!/bin/bash
export MSYS_NO_PATHCONV=1
A="D:/Data/SDK/Android/platform-tools/adb.exe"
sleep 100
for i in $(seq 1 20); do
  "$A" devices 2>/dev/null | grep -q 34493389160027Q && "$A" -s 34493389160027Q shell getprop sys.boot_completed 2>/dev/null | grep -q 1 && break
  sleep 5
done
echo "=== soft21.log ==="
"$A" -s 34493389160027Q shell su -c 'cat /data/local/tmp/soft21.log' 2>&1 | tail -40
echo "=== now ==="
"$A" -s 34493389160027Q shell "uptime; pidof zygote64 system_server lspd 2>/dev/null" 2>&1
echo DONE
