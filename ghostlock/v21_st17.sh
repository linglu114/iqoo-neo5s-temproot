#!/system/bin/sh
echo '=== znctl ==='
/data/adb/ksu/bin/znctl status 2>/dev/null | grep -E 'zygote_states|modules64|inject_state|modules_with_issue'
echo '=== cli status ==='
/data/adb/lspd/cli status 2>&1
echo '=== system_server maps vector ==='
grep -c vector /proc/$(pidof system_server)/maps 2>/dev/null
echo '=== modules log ==='
M=$(ls -t /data/adb/lspd/log/modules_*.log 2>/dev/null | head -1)
echo "M=$M"
tail -40 "$M" 2>/dev/null
echo DONE