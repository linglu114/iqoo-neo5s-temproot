#!/system/bin/sh
SS=$(pidof system_server)
echo "ss=$SS"
echo "--- vector lines ---"
grep -i vector /proc/$SS/maps | head -6
echo "--- libzygisk lines ---"
grep -i zygisk /proc/$SS/maps | head -6
echo "--- cli ---"
/data/adb/lspd/cli status 2>&1 | head -5
echo "--- bridge log ---"
logcat -d -t 800 2>/dev/null | grep -iE "VectorZygiskBridge|VectorDaemon|LSPosed" | tail -8