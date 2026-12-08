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
# so it has no artefact of its own and ships inside the ipa, and `ios` refuses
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
signing_defines release
version_args "$VERSION"

# Each platform's symbols go to Crashlytics straight after its build. The
# Firebase app ids are the production ones, since release.sh only ever builds
# production.
#
# The two platforms upload differently. Android's Dart symbols go through the
# Firebase CLI, which converts them with Breakpad. On iOS that conversion fails
# on Flutter's symbol file, and Crashlytics does not want it anyway: it matches
# an iOS crash to a dSYM by UUID, and the archive's App.framework.dSYM carries
# the same Dart debug info under the same UUID as the shipped App binary. So
# iOS copies every dSYM in the archive next to the other symbols, where the
# next build cannot overwrite them, and sends them with Crashlytics' own
# upload-symbols tool.
#
# A failed upload does not fail the release. The binary is fine and the
# symbols are still on disk under build/symbols/<version>, so the fix is to
# rerun one command later, not to rebuild. It is printed where it happens and
# again at the end, so it is not lost in the build output.
CRASHLYTICS_ANDROID_APP=1:992422193970:android:22c35640a0e4105bc9c52b
CRASHLYTICS_IOS_APP=1:992422193970:ios:c1099390c911649bc9c52b
UPLOAD_DSYMS="$ROOT/packages/app/build/ios/SourcePackages/checkouts/firebase-ios-sdk/Crashlytics/upload-symbols"
ARCHIVE_DSYMS="$ROOT/packages/app/build/ios/archive/Runner.xcarchive/dSYMs"
PENDING_UPLOADS=()

PHONE_AAB="$ROOT/packages/app/build/app/outputs/bundle/productionRelease/app-production-release.aab"
WEAR_AAB="$ROOT/packages/app/build/wear/outputs/bundle/productionRelease/wear-production-release.aab"

# Runs the upload command it is given, and on failure queues it to be printed
# again at the end. The last argument is the folder being uploaded.
upload_symbols() {
  echo "==> Crashlytics symbols from ${*: -1}"
  if "$@"; then
    return 0
  fi
  local rerun
  rerun="$(printf '%q ' "$@")"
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
  upload_symbols firebase crashlytics:symbols:upload \
    --app="$CRASHLYTICS_ANDROID_APP" "$SYMBOLS/android"

  # The version is handed to the wear module by name rather than left for it to
  # find in local.properties, where it is only right if the phone build above
  # wrote it. Flutter's own unqualified bundleProductionRelease already builds
  # :wear as a side effect, but that is Flutter's business and could change, so
  # it is asked for by name. The old bundle goes first, so a Gradle run that
  # finishes without writing one cannot pass off the last release's watch app
  # as this one's.
  echo "==> Wear OS app bundle"
  rm -f "$WEAR_AAB"
  "$ROOT/tool/wear_release.sh" "$VERSION"
  if [[ ! -f "$WEAR_AAB" ]]; then
    echo "no wear bundle was produced at $WEAR_AAB" >&2
    exit 1
  fi
  echo "==> phone and wear bundles"
  "$ROOT/tool/check_bundles.sh" "$PHONE_AAB" "$WEAR_AAB"
fi

if [[ "$PLATFORM" != android ]]; then
  # Flutter reports success when the archive builds but the ipa export after
  # it fails, so a missing ipa is the only sign of a failed export. The last
  # build's ipa goes first, so it cannot be mistaken for this one's.
  echo "==> iOS archive"
  rm -rf "$ROOT/packages/app/build/ios/ipa" "$ROOT/packages/app/build/ios/archive"
  flutter build ipa --release --flavor production -t lib/main_production.dart \
    --obfuscate --split-debug-info="$SYMBOLS/ios" \
    "${VERSION_ARGS[@]}" "${DEFINES[@]}"
  rm -rf "$SYMBOLS/ios/dSYMs"
  cp -R "$ARCHIVE_DSYMS" "$SYMBOLS/ios/dSYMs"
  upload_symbols "$UPLOAD_DSYMS" --app-id "$CRASHLYTICS_IOS_APP" --platform ios \
    -- "$SYMBOLS/ios/dSYMs"

  # The watch app has no artefact of its own. A companion watch app is not
  # submitted separately and has no ipa: it is embedded in this one, under
  # Payload/Runner.app/Watch, and it reaches a wrist only by riding along.
  #
  # Whether it is embedded at all is a decision made in the project, not here:
  # `tool/watch_targets.rb --embed` turns it on, and plain
  # `tool/watch_targets.rb` takes it out again.
  IPA="$(find "$ROOT/packages/app/build/ios/ipa" -name '*.ipa' -print -quit 2>/dev/null || true)"
  if [[ -z "$IPA" ]]; then
    echo "the archive built but no ipa was exported; see the export error above" >&2
    exit 1
  fi

  PBXPROJ="$ROOT/packages/app/ios/Runner.xcodeproj/project.pbxproj"
  if grep -q 'Embed Watch Content' "$PBXPROJ"; then
    # Configured to embed, so the ipa had better contain it. A copy phase that
    # stops running fails silently: the ipa builds, uploads and installs, and
    # the only symptom is that nobody's watch ever offers the app.
    if grep -q 'Payload/Runner.app/Watch/.*\.app/' < <(unzip -l "$IPA"); then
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

  # The App Clip rides in the same way, and fails the same silent way.
  if grep -q 'PowerbillClip.app' "$ROOT/packages/app/ios/Runner.xcodeproj/project.pbxproj"; then
    if grep -q 'Payload/Runner.app/AppClips/PowerbillClip.app/' < <(unzip -l "$IPA"); then
      echo "==> App Clip is embedded"
    else
      echo "the project embeds an App Clip and the ipa has none" >&2
      exit 1
    fi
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
echo "  symbols  $SYMBOLS   (archive these with the release)"

if ((${#PENDING_UPLOADS[@]})); then
  echo >&2
  echo "WARNING: ${#PENDING_UPLOADS[@]} Crashlytics symbol upload(s) failed. Rerun:" >&2
  for rerun in "${PENDING_UPLOADS[@]}"; do
    echo "WARNING:   $rerun" >&2
  done
fi
