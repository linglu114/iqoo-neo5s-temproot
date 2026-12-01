#!/system/bin/sh
(sleep 3; kill -9 $(pidof system_server); sleep 95; echo "uptime: $(uptime)" > /data/local/tmp/soft21.log; pidof zygote64 system_server lspd >> /data/local/tmp/soft21.log 2>&1; cat /proc/net/unix | grep lspd >> /data/local/tmp/soft21.log 2>&1; tail -25 /data/adb/lspd/log/verbose_*.log >> /data/local/tmp/soft21.log 2>&1) &
echo 'BG_STARTED'
echo DONE