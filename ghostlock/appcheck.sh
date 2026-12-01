#!/system/bin/sh
echo "=== start settings ==="
am start -n com.android.settings/.Settings >/dev/null 2>&1
sleep 6
P=$(pidof com.android.settings)
echo "settings_pid=$P"
echo "settings_libz=$(grep -c libzygisk /proc/$P/maps 2>/dev/null)"
echo "settings_vec=$(grep vector /proc/$P/maps 2>/dev/null | grep -v -e 'org.matrix.vector.manager' -e 'InternalMmapVector' | wc -l)"
echo "--- all procs with libzygisk ---"
for p in $(ls /proc | grep -E '^[0-9]+$'); do
  c=$(grep -c libzygisk /proc/$p/maps 2>/dev/null)
  if [ "${c:-0}" -gt 0 ]; then
    n=$(cat /proc/$p/comm 2>/dev/null)
    echo "$p $n libz=$c"
  fi
done | head -15
