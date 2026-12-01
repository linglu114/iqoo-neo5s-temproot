#!/usr/bin/env bash
# 从原始 daemon.apk 复现「Dex 优化器包装」修复（置空 Dex2OatServer.d()V = onSelinuxEvent）
# 用法: bash ghostlock/build_dex2oat_patch.sh [原始 daemon.apk]
set -e
PROJ="D:/Data/Work/Project/IQOO-Neo5S"
JAVA="D:/DevEnv/Toolchains/Java/jdk-21/bin/java.exe"
APKTOOL="$PROJ/modules/apktool.jar"
ZIPALIGN="D:/DevEnv/SDKs/Android/build-tools/36.0.0/zipalign.exe"
SRC="${1:-$PROJ/modules/v21/daemon_v21.apk}"
WORK="$PROJ/modules/v21/dda"
PATCHED="$PROJ/modules/v21/dda_patched.apk"
OUT="$PROJ/modules/v21/daemon_new_aligned.apk"

echo "[1/5] apktool decode  <- $SRC"
rm -rf "$WORK"
"$JAVA" -jar "$APKTOOL" d -f -o "$WORK" "$SRC" >/dev/null

SMALI="$WORK/smali/org/matrix/vector/daemon/env/Dex2OatServer.smali"
echo "[2/5] patch d()V  <- $SMALI"
python "$PROJ/ghostlock/patch_dex2oat_perm.py" "$SMALI"

# 验证：d()V 方法体必须只剩 return-void
python - "$SMALI" <<'PY'
import sys
s = open(sys.argv[1], encoding='utf-8').read()
i = s.index('.method public final d()V')
j = s.index('.end method', i)
body = s[i:j]
assert 'return-void' in body, 'patch failed: no return-void'
assert 'b(Z)V' not in body and 'invoke-virtual' not in body, 'patch failed: body not emptied'
print('verify OK, body len', len(body))
PY

echo "[3/5] apktool build"
"$JAVA" -jar "$APKTOOL" b "$WORK" -o "$PATCHED" >/dev/null

echo "[4/5] zipalign -p 4"
"$ZIPALIGN" -f -p 4 "$PATCHED" "$OUT"
"$ZIPALIGN" -c -p 4 "$OUT" && echo "align check OK"

echo "[5/5] done"
ls -l "$SRC" "$PATCHED" "$OUT"
echo
echo "部署: adb push \"$OUT\" /data/local/tmp/daemon_new_aligned.apk"
echo "      adb push ghostlock/install_dex2oat_patch.sh /data/local/tmp/"
echo "      adb shell su -c 'sh /data/local/tmp/install_dex2oat_patch.sh'"
