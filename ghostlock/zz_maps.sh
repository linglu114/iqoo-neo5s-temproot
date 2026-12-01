#!/system/bin/sh
SS=$(pidof system_server); echo "system_server=$SS"
echo '=== zygisk in ss maps ==='
grep -iE 'zygisk|lspd|framework|lsposed' /proc/$SS/maps 2>/dev/null | head -20
echo '=== zn-native in ss maps ==='
grep -iE 'zn-|zygisk' /proc/$SS/maps 2>/dev/null | head -10
echo '=== zygote maps sample ==='
ZY=$(pidof zygote64); echo "zygote64=$ZY"
grep -iE 'zygisk|vector|lspd' /proc/$ZY/maps 2>/dev/null | head -20
echo '=== znctl zygote-blacklist ==='
/data/adb/modules/zygisksu/bin/zygiskd zygote-blacklist 2>&1 | head -10
/data/adb/modules/zygisksu/bin/zygiskd zygote-names 2>&1 | head -10