#!/bin/sh
set -eu
cd "$(dirname "$0")"
: "${ANDROID_NDK_HOME:?Set ANDROID_NDK_HOME}"
CXX="$ANDROID_NDK_HOME/toolchains/llvm/prebuilt/${NDK_HOST:-linux-x86_64}/bin/aarch64-linux-android28-clang++"
"$CXX" -std=c++17 -shared -fPIC -O2 -fvisibility=hidden -fno-exceptions -fno-rtti -mbranch-protection=standard -Wl,-z,max-page-size=16384 -static-libstdc++ native/flex.cpp -landroid -llog -ldl -lm -o native/libflex.so
gradle -p apk assembleDebug
