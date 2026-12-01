#!/system/bin/sh
PID=$(pidof org.matrix.vector.manager)
echo "PID=$PID"
logcat -d --pid=$PID 2>/dev/null | grep -iE 'error|exception|fail|abnormal|invalid' | tail -20
echo '=== all recent Vector lines ==='
logcat -d -t 8000 2>/dev/null | grep -iE 'vector(daemon|service|native|manager):' | tail -20
echo DONE