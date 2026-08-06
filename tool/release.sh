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

# Everything the build should not carry in source comes from the environment.
# A missing one fails here rather than shipping a binary pointed nowhere.
: "${POWERBILL_PRODUCTION_URL:?set POWERBILL_PRODUCTION_URL before releasing}"
: "${POWERBILL_SUPPORT_EMAIL:?set POWERBILL_SUPPORT_EMAIL before releasing}"

# POWERBILL_STAGING_URL is deliberately absent. A release build resolves to
# production whatever it is told, so passing the staging host would only bake
# an unreachable hostname into the shipped binary — see packages/dart_envs.
DEFINES=(
  --dart-define POWERBILL_PRODUCTION_URL="$POWERBILL_PRODUCTION_URL"
  --dart-define supportEmail="$POWERBILL_SUPPORT_EMAIL"
  # Optional, unlike the two above: there is no id until the app has a
  # listing, and an absent one simply disables the store fallback rather than
  # sending anyone to a "not found" page. Set it once the listing exists.
  --dart-define appStoreId="${POWERBILL_APP_STORE_ID:-}"
  --dart-define databaseName=powerbill.db
  --dart-define onesignalApiKey=8db8f333-48b7-4346-a7b6-f3af1ec88239
  --dart-define notificationChannel=PowerBillNotifier
  --dart-define projectId=powerbill-20793
  --dart-define messagingSenderId=992422193970
  --dart-define storageBucket=powerbill-20793.firebasestorage.app
  --dart-define bundleIdIosMac=ni.devotion.powerbill
  --dart-define appIdAndroid=1:992422193970:android:22c35640a0e4105bc9c52b
  --dart-define appIdIos=1:992422193970:ios:c1099390c911649bc9c52b
  --dart-define apiKeyFirebaseAndroid=AIzaSyBX9AyT7y81QqUIhgiFCijXJCYxgQVhAO8
  --dart-define apiKeyFirebaseIosMac=AIzaSyAUL3T5wvcD1sPxx9W_fWha_otf_zrnMGc
)

# The signing key is not defaulted. A release built without it talks to the API
# unsigned, which is a thing to decide rather than to discover.
if [[ -n "${POWERBILL_APP_PRIVATE_KEY:-}" ]]; then
  DEFINES+=(--dart-define "appPrivateKey=$POWERBILL_APP_PRIVATE_KEY")
else
  echo "warning: POWERBILL_APP_PRIVATE_KEY unset — this build will not sign requests" >&2
fi

echo "==> Android app bundle"
flutter build appbundle --release --flavor production -t lib/main_production.dart \
  --obfuscate --split-debug-info="$SYMBOLS/android" "${DEFINES[@]}"

echo "==> iOS archive"
flutter build ipa --release --flavor production -t lib/main_production.dart \
  --obfuscate --split-debug-info="$SYMBOLS/ios" "${DEFINES[@]}"

echo
echo "artefacts"
echo "  aab  packages/app/build/app/outputs/bundle/productionRelease/"
echo "  ipa  packages/app/build/ios/ipa/"
echo "  symbols  $SYMBOLS   <- archive these with the release"
