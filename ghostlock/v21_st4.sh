#!/system/bin/sh
L=/data/adb/lspd/log/verbose_2026-12-01T21:17:39.691788.log
echo '=== all Vector lines (first 60) ==='
grep -E 'I/(Vector|LSPosed)' "$L" 2>/dev/null | head -60
echo '=== socket/bridge refs ==='
grep -iE 'socket|listen|bridge|monitor|bind' "$L" 2>/dev/null | head -20
echo DONE