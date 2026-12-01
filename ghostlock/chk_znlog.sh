#!/system/bin/sh
echo ===KSOLOD===
ls -la /data/adb/ksu/log/ 2>&1 | tail -5
echo ===ZNLOG_ZVEC===
grep -i 'zygisk_vector' /data/adb/ksu/log/*.log 2>/dev/null | tail -10
echo ===ZN_SYSTEMSRV===
logcat -d 2>/dev/null | grep -iE 'zn-daemon.*(13207|27471)' | tail -10
echo ===VEC_FW===
logcat -d 2>/dev/null | grep -iE 'MatrixVector|vector.framework|Xposed' | tail -15