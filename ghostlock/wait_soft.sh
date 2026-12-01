#!/bin/bash
export MSYS_NO_PATHCONV=1
A="D:/Data/SDK/Android/platform-tools/adb.exe"
for i in $(seq 1 30); do
  sleep 5
  "$A" devices 2>/dev/null | grep -q 34493389160027Q && "$A" -s 34493389160027Q shell getprop sys.boot_completed 2>/dev/null | grep -q 1 && break
done
echo "=== ready after round $i ==="
"$A" -s 34493389160027Q shell "uptime; pidof zygote64 system_server lspd 2>/dev/null" 2>&1
echo "=== znctl ==="
"$A" -s 34493389160027Q shell "su -c '/data/adb/modules/zygisksu/bin/zygiskd status 2>/dev/null | head -14'" 2>&1
echo "=== crash tail ==="
"$A" -s 34493389160027Q shell "logcat -d -b crash -t 30 2>/dev/null | grep -E 'zygisk|LSPosed|Fatal signal' | tail -12" 2>&1
echo DONE
