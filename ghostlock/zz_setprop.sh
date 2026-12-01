#!/system/bin/sh
echo before; getprop init.svc.artd
setprop init.svc.artd running; echo "setprop rc=$?"
getprop init.svc.artd
echo '=== ls toolchains ==='