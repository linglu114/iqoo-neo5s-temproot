#!/system/bin/sh
LOG=/data/local/tmp/step4.out
exec > "$LOG" 2>&1
echo "=== step4 $(date) ==="
echo "--- blacklist ---"
znctl zygote-blacklist list 2>&1 | head -6
echo "--- zygote-names ---"
znctl zygote-names 2>&1 | head -6
echo "--- znmod reload ---"
znctl znmod reload 2>&1 | head -8
echo "--- dump-zn -sa ---"
znctl dump-zn -sa 2>&1 | head -30
echo "--- kill ss ---"
for p in $(pidof system_server); do kill -9 "$p" 2>/dev/null; done
sleep 50
SS=$(pidof system_server)
ZY=$(pidof zygote64)
echo "after: ss=$SS zy=$ZY"
echo "zy_libz=$(grep -c libzygisk /proc/$ZY/maps 2>/dev/null)"
echo "ss_libz=$(grep -c libzygisk /proc/$SS/maps 2>/dev/null)"
echo "ss_vec=$(grep vector /proc/$SS/maps 2>/dev/null | grep -v -e 'org.matrix.vector.manager' -e 'InternalMmapVector' | wc -l)"
echo "--- znctl status ---"
znctl status 2>&1 | grep -E "zygote_states|inject_state|hook_mode|modules"
echo "=== step4 done ==="
