#!/usr/bin/env bash
#
# Builds the store artefacts for a production release.
#
# Obfuscation and --split-debug-info always travel together: obfuscation
# refuses to run without it, and the symbol file it writes is the only way a
# crash report from the store is ever readable again. Keep the directory this
# produces with the release it came from — once it is gone, every stack trace
# from that build is permanently a list of hex offsets.
#
# Usage: tool/release.sh <version>      e.g. tool/release.sh 1.0.0+1
set -euo pipefail

VERSION="${1:?usage: tool/release.sh <version>, e.g. 1.0.0+1}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SYMBOLS="$ROOT/build/symbols/$VERSION"
cd "$ROOT/packages/app"

# The defines live next door, so `tool/apk.sh` builds against exactly the same
# list rather than against a copy of it that will one day disagree.
# shellcheck source=tool/defines.sh
source "$ROOT/tool/defines.sh"
version_args "$VERSION"

echo "==> Android app bundle"
flutter build appbundle --release --flavor production -t lib/main_production.dart \
  --obfuscate --split-debug-info="$SYMBOLS/android" \
  "${VERSION_ARGS[@]}" "${DEFINES[@]}"

echo "==> iOS archive"
flutter build ipa --release --flavor production -t lib/main_production.dart \
  --obfuscate --split-debug-info="$SYMBOLS/ios" \
  "${VERSION_ARGS[@]}" "${DEFINES[@]}"

echo
echo "artefacts"
echo "  aab  packages/app/build/app/outputs/bundle/productionRelease/"
echo "  ipa  packages/app/build/ios/ipa/"
echo "  symbols  $SYMBOLS   <- archive these with the release"
