#!/system/bin/sh
LOG=/data/local/tmp/blwrite.log
: > $LOG
id >> $LOG
echo "== before ==" >> $LOG
dd if=/dev/block/by-name/devinfo of=/data/local/tmp/devinfo_before.bin bs=4096 count=1 2>>$LOG
od -A x -t x1 -N 32 /data/local/tmp/devinfo_before.bin >> $LOG 2>&1
echo "== write 01 01 at 0x0D ==" >> $LOG
printf '\x01\x01' | dd of=/dev/block/by-name/devinfo bs=1 seek=13 conv=notrunc 2>>$LOG
echo "== after ==" >> $LOG
dd if=/dev/block/by-name/devinfo of=/data/local/tmp/devinfo_after.bin bs=4096 count=1 2>>$LOG
od -A x -t x1 -N 32 /data/local/tmp/devinfo_after.bin >> $LOG 2>&1
sync
echo BLWRITE_DONE >> $LOG
