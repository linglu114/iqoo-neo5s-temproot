#!/system/bin/sh
getprop | grep -E 'init.svc.zygote' 
setprop ctl.restart zygote
echo RESTART_ISSUED
sleep 20
echo ===SVC===; getprop | grep -E 'init.svc.zygote'
echo ===PS===; ps -A -o PID,NAME 2>/dev/null | grep -E 'zygote|zn-daemon|lspd'
echo ===BOOT===; getprop sys.boot_completed