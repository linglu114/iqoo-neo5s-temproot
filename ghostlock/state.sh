#!/system/bin/sh
SS=$(pidof system_server); ZY=$(pidof zygote64); ZY32=$(pidof zygote); L=$(pidof lspd); ZN=$(ps -A | grep -c '[z]n-daemon')
echo "ss=$SS zy64=$ZY zy32=$ZY32 lspd=$L zn=$ZN"
[ -n "$ZY" ] && echo "zy_libz=$(grep -c libzygisk /proc/$ZY/maps 2>/dev/null)"
[ -n "$SS" ] && echo "ss_libz=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)"
[ -n "$SS" ] && echo "ss_vec=$(grep vector /proc/$SS/maps 2>/dev/null | grep -v -e 'org.matrix.vector.manager' -e 'InternalMmapVector' | wc -l)"
[ -n "$L" ] && echo "lspd_ok=1" || echo "lspd_ok=0"
echo "--- znctl status ---"
znctl status 2>&1 | grep -E "zygote_states|inject_state|hook_mode|modules64"
echo "--- settings ---"
am start -n com.android.settings/.Settings >/dev/null 2>&1
sleep 5
P=$(pidof com.android.settings)
echo "settings=$P libz=$(grep -c libzygisk /proc/$P/maps 2>/dev/null)"
echo "--- cli status ---"
/data/adb/lspd/cli status 2>&1 | head -4
