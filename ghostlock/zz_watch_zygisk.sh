#!/system/bin/sh
logcat -c 2>/dev/null; logcat -b all -c 2>/dev/null
echo '=== before kill ==='
/data/adb/modules/zygisksu/bin/zygiskd status 2>&1 | grep -E 'zygote_states|modules64|inject_state'
kill -9 $(pidof system_server)
echo KILLED
sleep 45
echo '=== after ==='
SS=$(pidof system_server); echo "ss=$SS"
/data/adb/modules/zygisksu/bin/zygiskd status 2>&1 | grep -E 'zygote_states|zygote_state_0|modules64|inject_state'
echo '=== maps zygisk ==='
grep -ciE 'zygisk' /proc/$SS/maps 2>/dev/null
echo '=== logcat zygisk ==='
logcat -b all -d 2>/dev/null | grep -iE 'zygisk|zn-|vector|lspd|Vector' | head -40