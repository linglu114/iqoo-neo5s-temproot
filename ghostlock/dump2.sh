#!/system/bin/sh
LOG=/data/local/tmp/dump2.log
: > $LOG
id >> $LOG
echo "== devinfo full 4096 ==" >> $LOG
dd if=/dev/block/by-name/devinfo of=/data/local/tmp/devinfo_full.bin bs=4096 count=1 2>>$LOG
echo "== abl 4MB ==" >> $LOG
dd if=/dev/block/by-name/abl of=/data/local/tmp/abl_4m.img bs=4096 count=1024 2>>$LOG
echo "== xbl 1MB head ==" >> $LOG
dd if=/dev/block/by-name/xbl of=/data/local/tmp/xbl.img bs=4096 count=1792 2>>$LOG
ls -l /data/local/tmp/devinfo_full.bin /data/local/tmp/abl_4m.img /data/local/tmp/xbl.img >> $LOG 2>&1
sync
echo DUMP2_DONE >> $LOG
