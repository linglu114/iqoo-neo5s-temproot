#!/system/bin/sh
echo "--- lspd cli status ---"
/data/adb/lspd/cli status 2>&1 | head -20
echo "--- verbose latest ---"
for f in $(ls -t /data/adb/lspd/log/verbose_*.log 2>/dev/null | head -1); do echo "== $f"; tail -25 "$f"; done
