#!/system/bin/sh
echo ===PROPS===
getprop 2>/dev/null | grep -iE 'securitydetect|dynamicload|vivo.*(secur|detect)' | head -20
echo ===ACTION===
head -30 /data/adb/modules/zygisk_vector/action.sh 2>&1
echo ===CLI===
head -20 /data/adb/modules/zygisk_vector/cli 2>&1