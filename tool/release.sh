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
#
# There is no watch platform to ask for, because each watch app travels with
# its phone app. The Apple Watch app is a companion, not a separate submission,
# so it has no artefact of its own and ships inside the ipa. It is left out
# while it is being built; when the project is set to embed it, `ios` refuses
# to finish if the ipa does not actually contain it. The Wear OS app does have
# a bundle of its own, uploaded to the Wear OS form factor of the same Play
# listing, and `android` builds it right after the phone bundle and refuses to
# finish unless the two pair (see tool/check_bundles.sh).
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

# Crashlytics reads Dart frames from the same symbol files, so each platform's
# set is uploaded straight after its build. The Firebase app ids are the
# production ones, since release.sh only ever builds production.
#
# A failed upload does not fail the release. The binary is fine and the
# symbols are still on disk under build/symbols/<version>, so the fix is to
# rerun one command later, not to rebuild. It is printed where it happens and
# again at the end, so it is not lost in the build output.
CRASHLYTICS_ANDROID_APP=1:992422193970:android:22c35640a0e4105bc9c52b
CRASHLYTICS_IOS_APP=1:992422193970:ios:c1099390c911649bc9c52b
PENDING_UPLOADS=()

PHONE_AAB="$ROOT/packages/app/build/app/outputs/bundle/productionRelease/app-production-release.aab"
WEAR_AAB="$ROOT/packages/app/build/wear/outputs/bundle/productionRelease/wear-production-release.aab"

upload_symbols() {
  local command=(firebase crashlytics:symbols:upload --app="$1" "$2")
  echo "==> Crashlytics symbols from $2"
  if "${command[@]}"; then
    return 0
  fi
  local rerun
  rerun="$(printf '%q ' "${command[@]}")"
  PENDING_UPLOADS+=("$rerun")
  echo >&2
  echo "WARNING: the Crashlytics symbol upload FAILED." >&2
  echo "WARNING: crash reports from this build stay unreadable until it is rerun:" >&2
  echo "WARNING:   $rerun" >&2
  echo >&2
}

if [[ "$PLATFORM" != ios ]]; then
  echo "==> Android app bundle"
  flutter build appbundle --release --flavor production -t lib/main_production.dart \
    --obfuscate --split-debug-info="$SYMBOLS/android" \
    "${VERSION_ARGS[@]}" "${DEFINES[@]}"
  upload_symbols "$CRASHLYTICS_ANDROID_APP" "$SYMBOLS/android"

  # After the phone bundle, never before: the Flutter build is what writes this
  # release's flutter.versionName and flutter.versionCode into local.properties,
  # and the wear module takes its version from there. Flutter's own unqualified
  # bundleProductionRelease already builds :wear as a side effect, but that is
  # Flutter's business and could change, so it is asked for by name. The old
  # bundle goes first, so a Gradle run that finishes without writing one
  # cannot pass off the last release's watch app as this one's.
  echo "==> Wear OS app bundle"
  rm -f "$WEAR_AAB"
  (cd android && ./gradlew --console=plain :wear:bundleProductionRelease)
  if [[ ! -f "$WEAR_AAB" ]]; then
    echo "no wear bundle was produced at $WEAR_AAB" >&2
    exit 1
  fi
  echo "==> phone and wear bundles"
  "$ROOT/tool/check_bundles.sh" "$PHONE_AAB" "$WEAR_AAB"
fi

if [[ "$PLATFORM" != android ]]; then
  echo "==> iOS archive"
  flutter build ipa --release --flavor production -t lib/main_production.dart \
    --obfuscate --split-debug-info="$SYMBOLS/ios" \
    "${VERSION_ARGS[@]}" "${DEFINES[@]}"
  upload_symbols "$CRASHLYTICS_IOS_APP" "$SYMBOLS/ios"

  # The watch app has no artefact of its own. A companion watch app is not
  # submitted separately and has no ipa: it is embedded in this one, under
  # Payload/Runner.app/Watch, and it reaches a wrist only by riding along.
  #
  # Whether it is embedded at all is a decision made in the project, not here.
  # It is off while the watch app is being built, so an unfinished app is not
  # in every ipa. `tool/watch_targets.rb --embed` turns it on.
  IPA="$(find "$ROOT/packages/app/build/ios/ipa" -name '*.ipa' -print -quit 2>/dev/null || true)"
  if [[ -z "$IPA" ]]; then
    echo "no ipa was produced" >&2
    exit 1
  fi

  PBXPROJ="$ROOT/packages/app/ios/Runner.xcodeproj/project.pbxproj"
  if grep -q 'Embed Watch Content' "$PBXPROJ"; then
    # Configured to embed, so the ipa had better contain it. A copy phase that
    # stops running fails silently: the ipa builds, uploads and installs, and
    # the only symptom is that nobody's watch ever offers the app.
    if unzip -l "$IPA" | grep -q 'Payload/Runner.app/Watch/.*\.app/'; then
      echo "==> watch app is embedded"
      unzip -l "$IPA" | grep -oE 'Payload/Runner.app/Watch/[^/]+\.app/PlugIns/[^/]+\.appex/' |
        sort -u | sed 's/^/    /'
    else
      echo "the project embeds a watch app and the ipa has none" >&2
      exit 1
    fi
  else
    echo "==> no watch app in this build (tool/watch_targets.rb --embed adds it)"
  fi
fi

echo
echo "artefacts"
if [[ "$PLATFORM" != ios ]]; then
  echo "  aab   ${PHONE_AAB#"$ROOT"/}   for Play, phone"
  echo "  wear  ${WEAR_AAB#"$ROOT"/}   for Play, Wear OS form factor"
fi
[[ "$PLATFORM" != android ]] &&
  echo "  ipa  packages/app/build/ios/ipa/"
# Written per platform, so a one-platform build leaves the other's symbols from
# whenever it was last built. Archive the directory with the release either
# way: what is in it is what that release can still be debugged from.
echo "  symbols  $SYMBOLS   <- archive these with the release"

if ((${#PENDING_UPLOADS[@]})); then
  echo >&2
  echo "WARNING: ${#PENDING_UPLOADS[@]} Crashlytics symbol upload(s) failed. Rerun:" >&2
  for rerun in "${PENDING_UPLOADS[@]}"; do
    echo "WARNING:   $rerun" >&2
  done
fi
