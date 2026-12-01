#!/system/bin/sh
echo '--- latest tombstones ---'
ls -t /data/tombstones/ 2>/dev/null | head -4
T=$(ls -t /data/tombstones/tombstone_* 2>/dev/null | head -1); echo "file=$T"
echo '--- head of tombstone ---'
head -40 "$T" 2>/dev/null
echo '--- backtrace lines ---'
grep -E '#0[0-9] pc' "$T" 2>/dev/null | head -12
echo DONE