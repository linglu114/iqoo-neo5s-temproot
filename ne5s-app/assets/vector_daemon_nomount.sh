#!/system/bin/sh
# Vector lspd 启动包装（去掉模块 daemon 里的 mount tmpfs），由 injector.sh 调用。
# 模块原脚本 /data/adb/modules/zygisk_vector/daemon 会执行：
#   mount tmpfs -t tmpfs /data/resource-cache
# 在 toybox unshare 下这个挂载会传播到全局 namespace，导致 idmap2d 遍历 /data/resource-cache
# 报 Permission denied 并 SIGABRT，system_server 随之崩溃循环（2026-12-03 实测）。
# 同时必须 cd 到模块目录，否则相对路径 framework/lspd.dex 加载失败。
cd /data/adb/modules/zygisk_vector || exit 9
exec /system/bin/app_process -Djava.class.path=/data/adb/modules/zygisk_vector/daemon.apk /system/bin --nice-name=lspd org.matrix.vector.daemon.VectorDaemon "$@" >/dev/null 2>&1
