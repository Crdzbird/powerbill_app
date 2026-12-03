#!/usr/bin/env bash
#
# Fails unless a phone app bundle and a Wear OS app bundle can go out together
# on the one Play listing.
#
# Each rule here is one that would otherwise surface late, and quietly:
#
#   * Same application id and same signing certificate. Wear OS only lets a
#     phone app and a watch app talk over the Data Layer when both match. A
#     watch app signed with another key installs, opens and never hears from
#     the phone. Play re-signs both with the app signing key, but only if both
#     arrive signed with the upload key it knows.
#   * Different version codes. Play takes each version code once per listing,
#     across every form factor, so a watch bundle that reuses the phone's is
#     rejected at upload. The watch's is the phone's plus the offset in
#     packages/app/android/gradle.properties, which this reads rather than
#     repeats, and the check is that exact sum: it proves both came from the
#     same release build, not merely that they differ.
#   * Same version name, for the same reason the sum is checked.
#   * The watch bundle declares android.hardware.type.watch, which is what
#     makes Play offer it on the Wear OS form factor and nowhere else.
#
# The manifest inside an app bundle is protobuf, which aapt2 reads only from
# inside an archive, so it is lifted out into a zip of its own. bundletool
# would do the same in one command, but it is one more thing to install, and
# aapt2 is already in every Android SDK that can build these bundles.
#
# Usage: tool/check_bundles.sh <phone.aab> <wear.aab>
set -euo pipefail

PHONE="${1:?usage: tool/check_bundles.sh <phone.aab> <wear.aab>}"
WEAR="${2:?usage: tool/check_bundles.sh <phone.aab> <wear.aab>}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ANDROID="$ROOT/packages/app/android"

fail() {
  echo "check_bundles: $*" >&2
  exit 1
}

for bundle in "$PHONE" "$WEAR"; do
  [[ -f "$bundle" ]] || fail "no bundle at $bundle"
done

OFFSET="$(sed -n 's/^powerbill\.wearVersionCodeOffset=//p' "$ANDROID/gradle.properties")"
[[ "$OFFSET" =~ ^[0-9]+$ ]] ||
  fail "powerbill.wearVersionCodeOffset is missing from $ANDROID/gradle.properties"

SDK="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}"
if [[ -z "$SDK" && -f "$ANDROID/local.properties" ]]; then
  SDK="$(sed -n 's/^sdk\.dir=//p' "$ANDROID/local.properties")"
fi
[[ -n "$SDK" && -d "$SDK/build-tools" ]] ||
  fail "no Android SDK found; set ANDROID_HOME"
TOOLS="$(find "$SDK/build-tools" -mindepth 1 -maxdepth 1 -type d | sort -V | tail -1)"
AAPT2="$TOOLS/aapt2"
[[ -x "$AAPT2" ]] || fail "no aapt2 in $TOOLS"

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

manifest() {
  local dir="$WORK/$2"
  mkdir -p "$dir"
  unzip -q -o -j "$1" base/manifest/AndroidManifest.xml -d "$dir"
  (cd "$dir" && zip -q manifest.zip AndroidManifest.xml)
  "$AAPT2" dump xmltree --file AndroidManifest.xml "$dir/manifest.zip"
}

package_of() { grep -m1 ' A: package=' | sed -E 's/.*package="([^"]*)".*/\1/'; }
code_of() { grep -m1 ':versionCode(' | sed -E 's/.*\)=([0-9]+) .*/\1/'; }
name_of() { grep -m1 ':versionName(' | sed -E 's/.*\)="([^"]*)".*/\1/'; }

certificate() {
  local verify
  verify="$(jarsigner -verify "$1" 2>&1 || true)"
  grep -q '^jar verified\.' <<<"$verify" ||
    fail "$1 is not validly signed: $(grep -m1 . <<<"$verify")"
  keytool -printcert -jarfile "$1" | grep -m1 'SHA256:' | awk '{print $2}'
}

PHONE_MANIFEST="$(manifest "$PHONE" phone)"
WEAR_MANIFEST="$(manifest "$WEAR" wear)"

PHONE_PACKAGE="$(package_of <<<"$PHONE_MANIFEST")"
WEAR_PACKAGE="$(package_of <<<"$WEAR_MANIFEST")"
PHONE_CODE="$(code_of <<<"$PHONE_MANIFEST")"
WEAR_CODE="$(code_of <<<"$WEAR_MANIFEST")"
PHONE_NAME="$(name_of <<<"$PHONE_MANIFEST")"
WEAR_NAME="$(name_of <<<"$WEAR_MANIFEST")"
PHONE_CERT="$(certificate "$PHONE")"
WEAR_CERT="$(certificate "$WEAR")"

echo "           phone                    wear"
printf '  package  %-24s %s\n' "$PHONE_PACKAGE" "$WEAR_PACKAGE"
printf '  code     %-24s %s\n' "$PHONE_CODE" "$WEAR_CODE"
printf '  name     %-24s %s\n' "$PHONE_NAME" "$WEAR_NAME"
echo "  signer   phone $PHONE_CERT"
echo "           wear  $WEAR_CERT"

[[ -n "$PHONE_PACKAGE" && "$PHONE_PACKAGE" == "$WEAR_PACKAGE" ]] ||
  fail "application ids differ, so the phone and the watch app will never pair"
[[ -n "$PHONE_CERT" && "$PHONE_CERT" == "$WEAR_CERT" ]] ||
  fail "signing certificates differ, so the phone and the watch app will never pair"
[[ "$PHONE_CODE" =~ ^[0-9]+$ && "$WEAR_CODE" == "$((PHONE_CODE + OFFSET))" ]] ||
  fail "wear version code $WEAR_CODE is not phone $PHONE_CODE plus $OFFSET"
[[ -n "$PHONE_NAME" && "$PHONE_NAME" == "$WEAR_NAME" ]] ||
  fail "version names differ: phone $PHONE_NAME, wear $WEAR_NAME"
grep -q 'E: uses-feature' <<<"$WEAR_MANIFEST" &&
  grep -q '="android.hardware.type.watch"' <<<"$WEAR_MANIFEST" ||
  fail "the wear bundle does not declare android.hardware.type.watch"

echo "==> phone and wear bundles pair"
