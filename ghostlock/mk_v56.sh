#!/bin/bash
# generate v56 runner from v55
set -e
W=D:/Data/Work/Project/IQOO-Neo5S/ghostlock
sed -e 's/post_ksu_check2\.sh/post_ksu_check3.sh/g' -e 's/ips55\.txt/ips56.txt/g' -e 's/run_v55\.log/run_v56.log/g' -e 's/v55 devlayout/v56 direct6 hooks/' "$W/run_ksu_v55.sh" > "$W/run_ksu_v56.sh"
grep -n "post_ksu_check3\|ips56\|v56" "$W/run_ksu_v56.sh" | head
