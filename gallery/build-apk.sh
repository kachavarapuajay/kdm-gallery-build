#!/usr/bin/env bash
# Build the KDM Gallery release APK.
#
# Requirements: JDK 17 or newer, Android SDK (platform 36 + build-tools 36.0.0).
# Usage:  ./build-apk.sh            -> release APK, signed
#         ./build-apk.sh debug      -> debug APK (no signing needed)

set -euo pipefail
cd "$(dirname "$0")"

MODE="${1:-release}"

if [ -z "${JAVA_HOME:-}" ]; then
  echo "ERROR: JAVA_HOME is not set. Install JDK 17+ and export JAVA_HOME." >&2
  exit 1
fi
if [ -z "${ANDROID_SDK_ROOT:-${ANDROID_HOME:-}}" ]; then
  echo "ERROR: ANDROID_SDK_ROOT (or ANDROID_HOME) is not set." >&2
  exit 1
fi
SDK="${ANDROID_SDK_ROOT:-$ANDROID_HOME}"
echo "sdk.dir=$SDK" > local.properties

if [ "$MODE" = "debug" ]; then
  ./gradlew :app:assembleFossDebug
  echo
  echo "Debug APK: app/build/outputs/apk/foss/debug/"
  exit 0
fi

# Release builds need a signing key. Create a local one on first run.
KS="app/kdm-release.jks"
if [ ! -f "$KS" ]; then
  echo "No signing key found - generating $KS (keep this file safe, it identifies your app updates)."
  keytool -genkeypair -v \
    -keystore "$KS" -alias kdm \
    -keyalg RSA -keysize 4096 -validity 10000 \
    -storepass kdmgallery -keypass kdmgallery \
    -dname "CN=KDM Gallery, O=KDM, C=IN"
fi
cat > keystore.properties <<EOF
storePassword=kdmgallery
keyPassword=kdmgallery
keyAlias=kdm
storeFile=kdm-release.jks
EOF

./gradlew :app:assembleFossRelease
echo
echo "Release APK: app/build/outputs/apk/foss/release/"
ls -1 app/build/outputs/apk/foss/release/*.apk 2>/dev/null || true
echo
echo "Install on a connected device with:"
echo "  adb install -r app/build/outputs/apk/foss/release/*.apk"
