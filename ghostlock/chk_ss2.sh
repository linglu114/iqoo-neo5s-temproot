#!/system/bin/sh
for i in 1 2 3 4 5 6 7 8 9 10; do
  sleep 8
  S=$(service check activity 2>&1)
  echo "try $i: $S | boot=$(getprop sys.boot_completed)"
  case "$S" in *"found") break;; esac
done
echo '--- zygote/system_server ---'
ps -A -o PID,PPID,NAME,ELAPSED 2>/dev/null | grep -E 'system_server|zygote64'
echo '--- lspd ---'
ps -A -o PID,NAME,ELAPSED 2>/dev/null | grep -i lspd
echo '--- LSPosed logcat ---'
logcat -d 2>/dev/null | grep -E 'LSPosed' | tail -18
echo DONE