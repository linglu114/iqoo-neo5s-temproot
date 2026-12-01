#!/bin/bash
mkdir -p /d/DevEnv/Caches/gradle || exit 1
cd /d/DevEnv/Caches/gradle || exit 1
export HTTPS_PROXY=http://127.0.0.1:7897
export HTTP_PROXY=http://127.0.0.1:7897
if [ -f gradle-9.7.1-bin.zip ] && [ $(stat -c%s gradle-9.7.1-bin.zip) -gt 100000000 ]; then
  echo "already downloaded $(stat -c%s gradle-9.7.1-bin.zip)"
else
  curl -L --retry 3 -o gradle-9.7.1-bin.zip https://services.gradle.org/distributions/gradle-9.7.1-bin.zip
  echo "downloaded $(stat -c%s gradle-9.7.1-bin.zip 2>/dev/null)"
fi
