#!/usr/bin/env bash
#
# Builds the production Wear OS app bundle on its own, at a given version.
#
# `tool/release.sh android` calls this right after the phone bundle, and then
# checks that the two pair. Run alone, it rebuilds just the watch app, which is
# what to do when only the watch app changed, or to check that it still builds
# for release. A bundle made alone still has to go up with the phone bundle of
# the same version: Play pairs them by version.
#
# The version is passed to Gradle rather than read from local.properties,
# where it is whatever the last Flutter build wrote. The bundle's version code
# is the phone's plus the offset in packages/app/android/gradle.properties.
#
# Signing comes from the ANDROID_KEYSTORE_* variables or key.properties, the
# same as the phone bundle, since the two only talk when both match.
#
# Usage: tool/wear_release.sh <name+build>, e.g. tool/wear_release.sh 1.2.0+14
set -euo pipefail

VERSION="${1:?usage: tool/wear_release.sh <name+build>, e.g. 1.2.0+14}"
if [[ "$VERSION" != *+* ]]; then
  echo "the version needs a build number: $VERSION+<build>" >&2
  exit 2
fi

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/packages/app/android"
./gradlew --console=plain :wear:bundleProductionRelease \
  -Ppowerbill.versionName="${VERSION%%+*}" \
  -Ppowerbill.versionCode="${VERSION#*+}"
