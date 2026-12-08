#!/usr/bin/env bash
#
# Builds a release APK — the artefact you sideload to put a real build on a
# real device, for yourself or for someone testing.
#
# Not the thing you upload. The store takes the app bundle from
# tool/release.sh; this is the same build shaped for installing directly.
# It uses that script's define list rather than a copy, which is the whole
# point of the split: the two Makefiles that once carried their own copies had
# both rotted to where nothing they produced would start.
#
# Split per ABI, so each file is an install for one architecture rather than
# one fat binary carrying both. Obfuscated with its symbols kept, on the same
# terms as a release: a crash from a build you handed to a tester is exactly as
# unreadable without them.
#
# Usage: tool/apk.sh <version>      e.g. tool/apk.sh 1.0.0+1
set -euo pipefail

VERSION="${1:?usage: tool/apk.sh <version>, e.g. 1.0.0+1}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SYMBOLS="$ROOT/build/symbols/$VERSION"
cd "$ROOT/packages/app"

# shellcheck source=tool/defines.sh
source "$ROOT/tool/defines.sh"
signing_defines release
version_args "$VERSION"

echo "==> Android APK"
flutter build apk --release --flavor production -t lib/main_production.dart \
  --split-per-abi \
  --obfuscate --split-debug-info="$SYMBOLS/android" \
  "${VERSION_ARGS[@]}" "${DEFINES[@]}"

echo
echo "artefacts"
echo "  apk  packages/app/build/app/outputs/flutter-apk/"
echo "  symbols  $SYMBOLS   <- keep these if the build leaves your machine"
