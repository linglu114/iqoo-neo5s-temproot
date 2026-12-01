#!/system/bin/sh
echo '=== count backtrace blocks ==='
grep -c '^backtrace:' /data/tombstones/tombstone_28
echo '=== thread 19667 section ==='
awk '/pid: 19667/{f=1} f&&/^backtrace:/{c++} f&&c<=1{print} f&&c==1&&/^$/{exit}' /data/tombstones/tombstone_28 | head -20
echo '=== all backtrace #00 lines ==='
grep -A1 '^backtrace:' /data/tombstones/tombstone_28 | grep '#00' | head -20
echo '=== registers ==='
grep -A8 'signal 11 (SIGSEGV)' /data/tombstones/tombstone_28 | head -12
echo DONE