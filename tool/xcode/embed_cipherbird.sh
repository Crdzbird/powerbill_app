#!/usr/bin/env bash
#
# Copies the CipherBird engine into the App Clip and signs it.
#
# The app gets the engine from the cipherbird plugin through Swift Package
# Manager. The clip is a separate app that does not link the plugin, so it
# takes the same framework, for the platform being built, from the plugin's
# package that Flutter links under Flutter/ephemeral. Found by pattern rather
# than by a path in the Xcode project, so a plugin upgrade needs no edit here.
#
# Run as an Xcode build phase of the clip, before the clip itself is signed.
set -euo pipefail

slice=ios-arm64
if [[ "${PLATFORM_NAME}" == iphonesimulator ]]; then
  slice=ios-arm64-simulator
fi

shopt -s nullglob
matches=("${SRCROOT}"/Flutter/ephemeral/Packages/.packages/cipherbird-*/CipherBird.xcframework/"$slice"/CipherBird.framework)
shopt -u nullglob

if [[ ${#matches[@]} -eq 0 ]]; then
  case "${CONFIGURATION}" in
    Release*)
      echo "error: no CipherBird framework under Flutter/ephemeral; build through flutter"
      exit 1
      ;;
  esac
  echo "warning: no CipherBird framework under Flutter/ephemeral, so the clip will not sign requests"
  exit 0
fi

source="${matches[${#matches[@]}-1]}"
destination="${TARGET_BUILD_DIR}/${FRAMEWORKS_FOLDER_PATH}"
mkdir -p "$destination"
rsync -a --delete "$source" "$destination/"
touch "${DERIVED_FILE_DIR}/powerbill-cipherbird.stamp"

if [[ "${CODE_SIGNING_ALLOWED:-YES}" == YES && -n "${EXPANDED_CODE_SIGN_IDENTITY:-}" ]]; then
  codesign --force --sign "${EXPANDED_CODE_SIGN_IDENTITY}" --timestamp=none \
    "$destination/CipherBird.framework"
fi
