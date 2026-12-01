#!/system/bin/sh
T=$(ls -t /data/tombstones/tombstone_* 2>/dev/null | head -1); echo "file=$T"
grep -E 'Cmdline|signal|fault addr|lr |sp |pc |#0[0-5] ' "$T" | head -12
echo '=== full logcat ==='
logcat -d 2>/dev/null | grep -E '16016|Fatal|DEBUG|Abort' | head -25