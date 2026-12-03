#!/bin/bash
set -e
export MSYS_NO_PATHCONV=1
ROOT="$(cd "$(dirname "$0")/.." && pwd)"   # 先固化绝对路径：下面 cd 之后就再也解析不了相对 $0
cd "$ROOT/ne5s-app" || exit 1
# ANDROID_HOME 常是 Windows 形式（D:\\...），javac/aapt2 会把反斜杠当转义 → 统一转成 MSYS 正斜杠路径
# 注意：这台 MSYS 没有 cygpath，手工把反斜杠转正斜杠（D:\x → D:/x，Windows javac 认这种形式）
AH="${ANDROID_HOME:-D:/DevEnv/SDKs/Android}"
AH="${AH//\\//}"
BTW="${BTW:-$AH/build-tools/36.0.0}"
AJW="${AJW:-$AH/platforms/android-36/android.jar}"
# cwd 已切到 ne5s-app；Windows 版 javac/d8 不认 /d/... 形式，改用相对路径
# 版本号：默认 4/3.1，可用 --version-code 5 --version-name 3.2 或 VCODE/VNAME 环境变量覆盖
VCODE="${VCODE:-4}"
VNAME="${VNAME:-3.1}"
while [ $# -gt 0 ]; do
  case "$1" in
    --version-code) VCODE="$2"; shift 2 ;;
    --version-name) VNAME="$2"; shift 2 ;;
    *) echo "未知参数：$1"; exit 2 ;;
  esac
done
SHIZUKU="../shizuku/libs"
JH="${JAVA_HOME:-/d/DevEnv/Toolchains/Java/jdk-21}"
export PATH="$JH/bin:$PATH"
rm -rf build && mkdir -p build/classes build/dex

echo "=== [1/6] javac ==="
javac -nowarn -source 17 -target 17 -encoding UTF-8 \
  -classpath "$AJW;$SHIZUKU/api-classes.jar;$SHIZUKU/provider-classes.jar;$SHIZUKU/aidl-classes.jar;$SHIZUKU/shared-classes.jar" \
  -d build/classes \
  $(find src -name '*.java') 2>&1 | grep -v 'bootclasspath' || true
echo "classes: $(find build/classes -name '*.class' | wc -l)"
if [ "$(find build/classes -name '*.class' | wc -l)" = "0" ]; then echo JAVAC_FAILED; exit 1; fi

echo "=== [2/6] jar+d8 ==="
jar cf build/classes.jar -C build/classes .
java -cp "$BTW/lib/d8.jar" com.android.tools.r8.D8 --lib "$AJW" --min-api 31 --output build/dex build/classes.jar "$SHIZUKU/api-classes.jar" "$SHIZUKU/provider-classes.jar" "$SHIZUKU/aidl-classes.jar" "$SHIZUKU/shared-classes.jar" 2>&1 | tail -5
ls -l build/dex/

echo "=== [3/6] aapt2 link ==="
"$BTW/aapt2.exe" link -o build/base.apk -I "$AJW" --manifest AndroidManifest.xml -A assets --min-sdk-version 31 --target-sdk-version 36 --version-code "$VCODE" --version-name "$VNAME"
ls -l build/base.apk

echo "=== [4/6] add classes.dex ==="
python - <<'PY'
import zipfile, shutil, os
b = os.path.abspath('build')
shutil.copy(b + "/base.apk", b + "/withdex.apk")
with zipfile.ZipFile(b + "/withdex.apk", 'a', zipfile.ZIP_DEFLATED) as z:
    z.write(b + "/dex/classes.dex", 'classes.dex')
print('withdex', os.path.getsize(b + "/withdex.apk"))
PY

echo "=== [5/6] zipalign ==="
"$BTW/zipalign.exe" -f -p 4 build/withdex.apk build/aligned.apk
ls -l build/aligned.apk

echo "=== [6/6] sign ==="
if [ ! -f debug.keystore ]; then
  keytool -genkeypair -keystore debug.keystore -alias androiddebugkey -storepass android -keypass android -keyalg RSA --keysize 2048 -validity 10000 -dname "CN=Android Debug,O=Android,C=US" >/dev/null 2>&1
fi
java -jar "$BTW/lib/apksigner.jar" sign --ks debug.keystore --ks-pass pass:android --key-pass pass:android --out build/toolbox-signed.apk build/aligned.apk 2>&1 | tail -5
ls -l build/toolbox-signed.apk && echo BUILD_OK
