#!/system/bin/sh
SS=$(pidof system_server)
echo "system_server=$SS"
kill -9 $SS
echo KILLED