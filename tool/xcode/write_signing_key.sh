#!/usr/bin/env bash
#
# Writes the request-signing key a build was given into the target's
# Info.plist, for the home screen widget and the App Clip. Both call the API
# from Swift and cannot read dart-defines, so this hands them the same
# appSigningKey and appSigningKeyId the Dart client was built with.
#
# The rule matches AppSignerPolicy in remote_powerbill: a Release
# configuration takes the production key and nothing else, and every other
# configuration takes anything but the production key. A Release build with
# the wrong key fails here rather than shipping a widget the API rejects.
#
# Run as an Xcode build phase, after the Info.plist is processed.
set -euo pipefail

key=""
kid=""
IFS=',' read -ra items <<< "${DART_DEFINES:-}"
for item in "${items[@]}"; do
  decoded=$(printf '%s' "$item" | base64 --decode 2>/dev/null || true)
  case "$decoded" in
    appSigningKey=*) key="${decoded#appSigningKey=}" ;;
    appSigningKeyId=*) kid="${decoded#appSigningKeyId=}" ;;
  esac
done

plist="${TARGET_BUILD_DIR}/${INFOPLIST_PATH}"
/usr/libexec/PlistBuddy -c "Delete :PowerbillSigningKey" "$plist" 2>/dev/null || true
/usr/libexec/PlistBuddy -c "Delete :PowerbillSigningKeyId" "$plist" 2>/dev/null || true
touch "${DERIVED_FILE_DIR}/powerbill-signing-key.stamp"

release=false
case "${CONFIGURATION}" in
  Release*) release=true ;;
esac

if [[ -z "$key" || -z "$kid" ]]; then
  echo "warning: no signing key in DART_DEFINES, so ${TARGET_NAME} will not sign requests"
  exit 0
fi
if [[ "$release" == true && "$kid" != prod ]]; then
  echo "error: ${CONFIGURATION} signs with the production key only, and was given '$kid'"
  exit 1
fi
if [[ "$release" == false && "$kid" == prod ]]; then
  echo "warning: refusing the production key in ${CONFIGURATION}, so ${TARGET_NAME} will not sign requests"
  exit 0
fi

/usr/libexec/PlistBuddy -c "Add :PowerbillSigningKey string $key" "$plist"
/usr/libexec/PlistBuddy -c "Add :PowerbillSigningKeyId string $kid" "$plist"
