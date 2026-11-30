#!/bin/bash
cd ~/ksunext/kernel || exit 1
aarch64-linux-gnu-nm -u kernelsu.ko | awk '{print $2}' | sort -u > /tmp/und.txt
SYMS="/mnt/d/Data/Work/Project/IQOO-Neo5S/ghostlock/syms_all.txt"
grep -oE '__ksymtab_(gpl_)?[A-Za-z0-9_]+' "$SYMS" | sed -E 's/^__ksymtab_(gpl_)?//' | sort -u > /tmp/exp.txt
echo "UND=$(wc -l < /tmp/und.txt) EXP=$(wc -l < /tmp/exp.txt)"
echo "--- MISSING (not exported by kernel) ---"
comm -23 /tmp/und.txt /tmp/exp.txt
