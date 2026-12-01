#!/system/bin/sh
SS=$(pidof system_server); echo "ss=$SS"
/data/adb/modules/zygisksu/bin/zygiskd status 2>&1 | grep -E 'zygote_state|modules64|inject'
echo '=== maps hits ==='
grep -icE 'zygisk' /proc/$SS/maps 2>/dev/null || echo 0
echo '=== logcat ==='
logcat -b all -d 2>/dev/null | grep -iE 'zygisk|zn-|vector|lspd' | head -30