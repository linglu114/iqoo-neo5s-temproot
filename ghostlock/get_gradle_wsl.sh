#!/bin/bash
cd /mnt/d/DevEnv/Caches/gradle || exit 1
ls -l gradle-9.7.1-bin.zip 2>/dev/null
if [ ! -s gradle-9.7.1-bin.zip ] || [ $(stat -c%s gradle-9.7.1-bin.zip) -lt 100000000 ]; then
  rm -f gradle-9.7.1-bin.zip
  curl -sL --retry 3 -o gradle-9.7.1-bin.zip https://services.gradle.org/distributions/gradle-9.7.1-bin.zip
fi
ls -l gradle-9.7.1-bin.zip
