#!/system/bin/sh
for P in 18243 18271; do
  echo ===PID $P===
  cat /proc/$P/cmdline 2>/dev/null | tr '\0' ' '; echo
  cat /proc/$P/comm 2>/dev/null
  grep -E 'State|PPid' /proc/$P/status 2>/dev/null
  cat /proc/$P/wchan 2>/dev/null; echo
done
echo ===LOGS===
ls -la /data/adb/lspd/log/
tail -20 /data/adb/lspd/log/modules_2026-12-01T20:08:14.174622.log 2>&1