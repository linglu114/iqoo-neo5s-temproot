#!/system/bin/sh
echo "--- ps -Z daemon/ksud/init ---"
ps -AZ 2>/dev/null | grep -E "zn-daemon|ksud|zygiskd|lspd" | head
echo "--- zygisksu sepolicy.rule ---"
cat /data/adb/modules/zygisksu/sepolicy.rule 2>/dev/null
echo "--- vector sepolicy.rule ---"
cat /data/adb/modules/zygisk_vector/sepolicy.rule 2>/dev/null
echo "--- domains grep ---"
ls /sys/fs/selinux/ 2>/dev/null | head
