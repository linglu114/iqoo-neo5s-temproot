#!/system/bin/sh
echo '--- runcon available? ---'
which runcon 2>&1
echo '--- try switch to system_server ---'
runcon u:r:system_server:s0 sh -c 'id -Z; echo RC=$?' 2>&1 | head -5
echo '--- try switch to magisk-ish / su ---'
runcon u:r:su:s0 sh -c 'id -Z' 2>&1 | head -3
runcon u:r:shell:s0 sh -c 'id -Z' 2>&1 | head -3
echo DONE