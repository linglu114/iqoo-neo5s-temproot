#!/system/bin/sh
# root 上下文执行：把关键分区裸读出来
dd if=/dev/block/sde26 of=/data/local/tmp/devinfo.bin bs=2048 count=1 2>/dev/null
dd if=/dev/block/by-name/abl of=/data/local/tmp/abl.img bs=4096 count=512 2>/dev/null
for f in sde26 abl; do
  s=$(cat /sys/class/block/$f/start 2>/dev/null)
  n=$(cat /sys/class/block/$f/size 2>/dev/null)
  echo "$f start=$s size=$n"
done > /data/local/tmp/gptinfo.txt
ls -l /data/local/tmp/devinfo.bin /data/local/tmp/abl.img >> /data/local/tmp/gptinfo.txt 2>&1
getprop | grep -iE "secureboot|rpmb|vbmeta|locked|build.software" >> /data/local/tmp/gptinfo.txt 2>&1
echo DONE >> /data/local/tmp/gptinfo.txt
