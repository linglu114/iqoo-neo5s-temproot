#!/bin/bash
set -e
ROOT=/d/Data/Work/Project/IQOO-Neo5S/ne5s-app
SDK=/d/DevEnv/SDKs/Android
BT=$SDK/build-tools/36.0.0
AJ=$SDK/platforms/android-36/android.jar
JH=/d/DevEnv/Toolchains/Java/jdk-21
export PATH="$JH/bin:$PATH"
cd "$ROOT" || exit 1
rm -rf build && mkdir -p build/classes build/dex

echo "=== [1/6] javac ==="
javac -nowarn -source 17 -target 17 -encoding UTF-8 -classpath "$AJ" -d build/classes $(find src -name '*.java') 2>&1 | grep -v 'bootclasspath' || true
echo "classes: $(find build/classes -name '*.class' | wc -l)"

echo "=== [2/6] d8 (java -cp) ==="
java -cp "$BT/lib/d8.jar" com.android.tools.r8.D8 --lib "$AJ" --min-api 31 --output build/dex $(find build/classes -name '*.class' | tr '\n' ' ') 2>&1 | tail -5
ls -l build/dex/

echo "=== [3/6] aapt2 link ==="
"$BT/aapt2.exe" link -o build/base.apk -I "$AJ" --manifest AndroidManifest.xml -A assets --min-sdk-version 31 --target-sdk-version 36 --version-code 1 --version-name 1.0
ls -l build/base.apk

echo "=== [4/6] add classes.dex ==="
python - <<'PY'
import zipfile, shutil, os
b = r"D:/Data/Work/Project/IQOO-Neo5S/ne5s-app/build"
shutil.copy(b + "/base.apk", b + "/withdex.apk")
with zipfile.ZipFile(b + "/withdex.apk", 'a', zipfile.ZIP_DEFLATED) as z:
    z.write(b + "/dex/classes.dex", 'classes.dex')
print('withdex', os.path.getsize(b + "/withdex.apk"))
PY

echo "=== [5/6] zipalign ==="
"$BT/zipalign.exe" -f -p 4 build/withdex.apk build/aligned.apk
ls -l build/aligned.apk

echo "=== [6/6] sign ==="
if [ ! -f debug.keystore ]; then
  keytool -genkeypair -keystore debug.keystore -alias androiddebugkey -storepass android -keypass android -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=Android Debug,O=Android,C=US" >/dev/null 2>&1
fi
java -jar "$BT/lib/apksigner.jar" sign --ks debug.keystore --ks-pass pass:android --key-pass pass:android --out build/probe-signed.apk build/aligned.apk 2>&1 | tail -5
ls -l build/probe-signed.apk && echo BUILD_OK
