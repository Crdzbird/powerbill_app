#!/usr/bin/env bash
#
# Builds the store artefacts for a production release.
#
# Obfuscation and --split-debug-info always travel together: obfuscation
# refuses to run without it, and the symbol file it writes is the only way a
# crash report from the store is ever readable again. Keep the directory this
# produces with the release it came from. Once it is gone, every stack trace
# from that build is permanently a list of hex offsets.
#
# The platform argument exists because the two stores do not move together. A
# rejected iOS build that needs a resubmission has nothing to do with the aab
# already live on Play, and rebuilding both to fix one wastes the slower half.
# Both is still the default, because a release usually is both.
#
# Usage: tool/release.sh <version> [ios|android|all]
#        tool/release.sh 1.0.0+1            both
#        tool/release.sh 1.0.0+1 ios        the ipa alone
set -euo pipefail

VERSION="${1:?usage: tool/release.sh <version> [ios|android|all], e.g. 1.0.0+1}"
PLATFORM="${2:-all}"
case "$PLATFORM" in
  ios | android | all) ;;
  *)
    echo "unknown platform '$PLATFORM'. Use ios, android, or all." >&2
    exit 2
    ;;
esac

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SYMBOLS="$ROOT/build/symbols/$VERSION"
cd "$ROOT/packages/app"

# The defines live next door, so `tool/apk.sh` builds against exactly the same
# list rather than against a copy of it that will one day disagree.
# shellcheck source=tool/defines.sh
source "$ROOT/tool/defines.sh"
version_args "$VERSION"

if [[ "$PLATFORM" != ios ]]; then
  echo "==> Android app bundle"
  flutter build appbundle --release --flavor production -t lib/main_production.dart \
    --obfuscate --split-debug-info="$SYMBOLS/android" \
    "${VERSION_ARGS[@]}" "${DEFINES[@]}"
fi

if [[ "$PLATFORM" != android ]]; then
  echo "==> iOS archive"
  flutter build ipa --release --flavor production -t lib/main_production.dart \
    --obfuscate --split-debug-info="$SYMBOLS/ios" \
    "${VERSION_ARGS[@]}" "${DEFINES[@]}"
fi

echo
echo "artefacts"
[[ "$PLATFORM" != ios ]] &&
  echo "  aab  packages/app/build/app/outputs/bundle/productionRelease/"
[[ "$PLATFORM" != android ]] &&
  echo "  ipa  packages/app/build/ios/ipa/"
# Written per platform, so a one-platform build leaves the other's symbols from
# whenever it was last built. Archive the directory with the release either
# way: what is in it is what that release can still be debugged from.
echo "  symbols  $SYMBOLS   <- archive these with the release"
