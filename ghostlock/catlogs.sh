#!/system/bin/sh
for f in chk3.out vec_fg.log stage_b4.out post_b.out ab.out killz.out killzy.out fixkill.out; do
  echo "########## $f ##########"
  cat /data/local/tmp/$f 2>/dev/null
  echo
done
