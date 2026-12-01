#!/system/bin/sh
# 段 B：zygote/system_server 重建后的验证（Vector 注入结果），需要 root
LOG=/data/local/tmp/post_b.out
exec > "$LOG" 2>&1
echo "=== POST-B start $(date) ==="
echo "who=$(id)"
echo "enforce=$(getenforce)"
echo "uname=$(uname -s)"
echo "--- znctl status ---"
/data/adb/ksu/bin/znctl status 2>&1 | grep -E "zygote_states|zygote_state_[01]|inject_state|hook_mode|root_status|modules64|modules32"
SS=$(pidof system_server)
ZY=$(pidof zygote64)
echo "system_server=$SS zygote64=$ZY lspd=$(pidof lspd)"
if [ -n "$SS" ]; then
  echo "ss_libzygisk=$(grep -c libzygisk /proc/$SS/maps 2>&1)"
  echo "ss_vector=$(grep -c vector /proc/$SS/maps 2>&1)"
fi
echo "--- lspd cli ---"
/data/adb/lspd/cli status 2>&1 | head -6
echo "--- VectorZygiskBridge ---"
logcat -d 2>/dev/null | grep -i "VectorZygiskBridge" | tail -5
echo "--- modules ---"
cat /proc/modules | grep -i kernelsu
echo "=== POST-B DONE $(date) ==="
