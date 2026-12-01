#!/bin/bash
cd /d/Data/Work/Project/IQOO-Neo5S/refs/ghostlock-app || exit 1
export JAVA_HOME=/d/DevEnv/Toolchains/Java/jdk-21
export PATH="$JAVA_HOME/bin:$PATH"
export HTTPS_PROXY=http://127.0.0.1:7897
export HTTP_PROXY=http://127.0.0.1:7897
java -version 2>&1 | head -2
./gradlew --version 2>&1 | tail -20
