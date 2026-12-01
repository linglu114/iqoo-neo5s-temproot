#!/system/bin/sh
SS=$(pidof system_server); Z=$(pidof zygote64)
echo "ss=$SS zygote=$Z lspd=$(pidof lspd)"
echo "--- znctl status ---"
/data/adb/ksu/bin/znctl status 2>&1 | grep -E "zygote_states|inject|modules"
echo "--- dump-zn ---"
/data/adb/ksu/bin/znctl dump-zn 2>&1 | head -20
echo "--- ss maps vector ---"
grep -c vector /proc/$SS/maps 2>/dev/null
grep -c -E "libzygisk|libzn_loader" /proc/$SS/maps 2>/dev/null
echo "--- logcat vector/lsposed ---"
logcat -d 2>/dev/null | grep -i -E "lsposed|matrix|VectorDaemon" | tail -15
echo "--- service serial ---"
service list 2>/dev/null | grep -i serial
