#!/system/bin/sh
T=$(ls -t /data/tombstones/tombstone_* 2>/dev/null | head -1); echo "file=$T"
head -60 "$T"
echo '=== backtrace ==='
grep -A 20 'backtrace:' "$T" | head -30