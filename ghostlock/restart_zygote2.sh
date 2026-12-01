#!/system/bin/sh
stop zygote; echo STOP_RC=$?
sleep 3
start zygote; echo START_RC=$?
sleep 15
echo ===SVC===; getprop | grep -E 'init.svc.zygote'
echo ===PS===; ps -A -o PID,NAME 2>/dev/null | grep -E 'zygote|zn-daemon|lspd'
echo ===BOOT===; getprop sys.boot_completed