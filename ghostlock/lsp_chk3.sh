#!/system/bin/sh
echo '=== tombstone_28 head ==='
head -30 /data/tombstones/tombstone_28
echo '=== backtrace ==='
grep -A 12 'backtrace:' /data/tombstones/tombstone_28 | head -30
echo '=== verbose tail ==='
tail -30 /data/adb/lspd/log/verbose_2026-12-01T20:55:37.478419.log
echo DONE