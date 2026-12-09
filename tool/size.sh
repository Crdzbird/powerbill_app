#!/usr/bin/env bash
#
# Builds the production release the way it ships, obfuscated and shrunk, and
# reports what takes the space: the arm64 phone APK, which is close to what a
# phone downloads from Play, and the Wear OS APK.
#
#   tool/size.sh 1.2.0+14
#
# Run it before and after a change that might add weight. The categories are
# the ones worth acting on: dex is Kotlin and Java after R8, libapp.so is the
# Dart code, libflutter.so is the engine and cannot shrink, and assets and
# fonts are whatever pubspec.yaml bundles.

set -euo pipefail

VERSION="${1:?usage: tool/size.sh <name+build>}"
NAME="${VERSION%+*}"
BUILD="${VERSION#*+}"

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=tool/defines.sh
source "$ROOT/tool/defines.sh"

SYMBOLS="$(mktemp -d)"
trap 'rm -rf "$SYMBOLS"' EXIT

cd "$ROOT/packages/app"
flutter build apk --release --flavor production -t lib/main_production.dart \
  --target-platform android-arm64 --split-per-abi \
  --obfuscate --split-debug-info="$SYMBOLS" \
  --build-name="$NAME" --build-number="$BUILD" \
  "${DEFINES[@]}"
(cd android && ./gradlew --console=plain -q :wear:assembleProductionRelease)

# Native libraries load straight from the APK (useLegacyPackaging = false),
# which on a 16 KB page device needs the zip entries and every library's LOAD
# segments aligned to 16 KB. A library that is not fails here, not on a phone.
PHONE_APK=build/app/outputs/flutter-apk/app-arm64-v8a-production-release.apk
SDK="${ANDROID_HOME:-$HOME/Library/Android/sdk}"
ZIPALIGN="$(ls -d "$SDK"/build-tools/*/ | sort -V | tail -1)zipalign"
READELF="$(ls -d "$SDK"/ndk/*/ | sort -V | tail -1)toolchains/llvm/prebuilt/darwin-x86_64/bin/llvm-readelf"
"$ZIPALIGN" -c -P 16 4 "$PHONE_APK"
LIBS="$(mktemp -d)"
unzip -q -o "$PHONE_APK" 'lib/*' -d "$LIBS"
for so in "$LIBS"/lib/*/*.so; do
  if "$READELF" -lW "$so" | awk '/LOAD/ {print $NF}' | grep -qvE '^0x(4000|8000|10000)$'; then
    echo "$(basename "$so") is not 16 KB aligned" >&2
    exit 1
  fi
done
rm -rf "$LIBS"
echo "native libraries: 16 KB aligned in the zip and in every LOAD segment"

python3 - "$PHONE_APK" \
  build/wear/outputs/apk/production/release/wear-production-release.apk <<'EOF'
import collections, os, sys, zipfile

def category(name):
    if name.endswith("libapp.so"):
        return "Dart code (libapp.so)"
    if name.endswith("libflutter.so"):
        return "Flutter engine"
    if name.endswith(".so"):
        return "other native"
    if name.endswith(".dex"):
        return "dex (after R8)"
    if name.endswith((".ttf", ".otf")):
        return "fonts"
    if "flutter_assets" in name:
        return "other assets"
    if name.startswith("res/") or name == "resources.arsc":
        return "Android resources"
    return "other"

for path in sys.argv[1:]:
    raw, packed = collections.Counter(), collections.Counter()
    for entry in zipfile.ZipFile(path).infolist():
        raw[category(entry.filename)] += entry.file_size
        packed[category(entry.filename)] += entry.compress_size
    print(f"\n{os.path.basename(path)}: {os.path.getsize(path) / 1e6:.2f} MB")
    for key, size in raw.most_common():
        print(f"  {key:24} {packed[key] / 1e6:6.2f} MB packed  {size / 1e6:6.2f} MB raw")
EOF
