#!/system/bin/sh
echo '=== module load logs ==='
logcat -b all -d 2>/dev/null | grep -iE 'loaded zygisk|preload|zygisk_lsposed|lsposed|LSPosed|Vector' | head -30
echo '=== system_server zygisk logs ==='
SS=$(pidof system_server)
logcat -b all -d 2>/dev/null | grep -E "^.* $SS " | grep -iE 'zygisk|zn-|lsp|vector' | head -20
echo '=== zn daemon recent ==='
logcat -b all -d 2>/dev/null | grep 'zn-daemon64' | tail -25