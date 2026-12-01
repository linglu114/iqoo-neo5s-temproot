#!/system/bin/sh
P=$(pidof system_server)
echo system_server=$P
kill -9 $P
echo KILLED