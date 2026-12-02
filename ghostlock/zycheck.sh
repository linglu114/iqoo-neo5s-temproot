#!/system/bin/sh
p=$(pidof "$1")
echo "pkg=$1 pid=$p"
[ -z "$p" ] && exit 1
echo "ctx=$(cat /proc/$p/attr/current 2>/dev/null)"
echo "zygisk_maps=$(grep -c zygisk /proc/$p/maps 2>/dev/null)"
echo "vec_maps=$(grep -c zygisk_vector /proc/$p/maps 2>/dev/null)"
ls -l /proc/$p/exe 2>/dev/null | sed "s/.*-> //"
