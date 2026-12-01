#!/system/bin/sh
echo '=== registers full ==='
grep -A10 'signal 11 (SIGSEGV)' /data/tombstones/tombstone_28 | head -12
echo '=== maps for 19639 ==='
awk '/Memory maps: 19639/,/^$/' /data/tombstones/tombstone_28 | head -40
echo DONE