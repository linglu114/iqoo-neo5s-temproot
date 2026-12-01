#!/system/bin/sh
SS=$(pidof system_server)
echo "ss=$SS lspd=$(pidof lspd)"
echo "vector maps in ss: $(grep -c -i vector /proc/$SS/maps)"
echo "zygisk maps in ss: $(grep -c libzygisk /proc/$SS/maps)"
echo "--- lspd log tail ---"
ls -t /data/adb/lspd/log/*.log 2>/dev/null | head -3
for f in $(ls -t /data/adb/lspd/log/*.log 2>/dev/null | head -1); do echo "== $f"; tail -30 "$f"; done
echo "--- VectorZygiskBridge ---"
logcat -d 2>/dev/null | grep -i -E "VectorZygisk|LSPApplicationService|SystemServerHelper" | tail -20
