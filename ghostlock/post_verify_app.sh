#!/system/bin/sh
LOG=/data/local/tmp/verify_app.out
exec > "$LOG" 2>&1
echo "=== VERIFY APP start $(date) ==="
/data/local/tmp/absmod /data/local/tmp/fixuts_dev.ko > /dev/null 2>&1
echo "id: $(id)"
echo "--- 1) untrusted_app 读 /proc/sla/wlan_stats ---"
runcon u:r:untrusted_app:s0 /system/bin/cat /proc/sla/wlan_stats > /dev/null 2>&1
echo "sla_as_app_rc=$?"
echo "--- 2) shell 读 /proc/sla/wlan_stats（对照）---"
runcon u:r:shell:s0 /system/bin/cat /proc/sla/wlan_stats > /dev/null 2>&1
echo "sla_as_shell_rc=$?"
echo "--- 3) untrusted_app 跑 perfips ---"
runcon u:r:untrusted_app:s0 /data/local/tmp/perfips 4 10 > /data/local/tmp/perf_app.txt 2>&1
echo "perf_as_app_rc=$? lines=$(wc -l < /data/local/tmp/perf_app.txt 2>/dev/null)"
echo "--- 4) untrusted_app 读 /proc/kallsyms ---"
runcon u:r:untrusted_app:s0 /system/bin/cat /proc/kallsyms > /dev/null 2>&1
echo "kallsyms_as_app_rc=$?"
echo "--- 5) untrusted_app 测 futex 可用性（pr --help）---"
runcon u:r:untrusted_app:s0 /data/local/tmp/pr 2>&1 | head -3
echo "pr_as_app_rc=$?"
echo "--- 6) untrusted_app 能否 exec app 私有目录（模拟）---"
mkdir -p /data/data/com.termux 2>/dev/null
cp /data/local/tmp/perfips /data/local/tmp/perf_copy 2>/dev/null
runcon u:r:untrusted_app:s0 /data/local/tmp/perf_copy 2 5 > /dev/null 2>&1
echo "exec_tmp_as_app_rc=$?"
echo "--- dmesg avc tail ---"
dmesg | grep -iE "avc.*(untrusted_app|qti_proc_sla|perf)" | tail -12
echo "=== VERIFY APP DONE $(date) ==="
