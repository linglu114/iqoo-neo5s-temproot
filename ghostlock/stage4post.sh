#!/system/bin/sh
LOG=/data/local/tmp/stage4.log
: > $LOG
id >> $LOG
echo "== devinfo now (is it 01 01 still?) ==" >> $LOG
dd if=/dev/block/by-name/devinfo of=/data/local/tmp/devinfo_now.bin bs=4096 count=1 2>>$LOG
od -A x -t x1 -N 32 /data/local/tmp/devinfo_now.bin >> $LOG 2>&1
echo "== persist first 64KB ==" >> $LOG
dd if=/dev/block/by-name/persist of=/data/local/tmp/persist_head.bin bs=65536 count=1 2>>$LOG
echo "== misc 4KB ==" >> $LOG
dd if=/dev/block/by-name/misc of=/data/local/tmp/misc.bin bs=4096 count=1 2>>$LOG
echo "== cmdline ==" >> $LOG
cat /proc/cmdline >> $LOG 2>&1
echo "== persist strings with unlock ==" >> $LOG
strings /data/local/tmp/persist_head.bin 2>/dev/null | grep -iE "unlock|lock|root|fuse" >> $LOG 2>&1
ls -l /data/local/tmp/devinfo_now.bin /data/local/tmp/persist_head.bin /data/local/tmp/misc.bin >> $LOG 2>&1
sync
echo STAGE4_DONE >> $LOG
