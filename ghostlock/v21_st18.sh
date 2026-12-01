#!/system/bin/sh
echo '=== logcat FakeLocation/Vector ==='
logcat -d -t 8000 2>/dev/null | grep -iE 'yinshibai|FakeLocation|VectorService|VectorFramework|libxposed|Loaded module|module.*load' | grep -viE 'PackageManager|ResourcesManager|Qcril' | tail -25
echo '=== maps in system_server for fake ==='
grep -iE 'fake|yinshibai' /proc/$(pidof system_server)/maps 2>/dev/null | head -5
echo '=== dexoat/dalvik cache for module ==='
find /data/adb/lspd -name '*.log' -newermt '-10 minutes' 2>/dev/null | head
echo DONE