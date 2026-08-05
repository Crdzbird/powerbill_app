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

# The URL is not passed here. POWERBILL_ENV is ignored in release builds, which
# always resolve to production — see packages/dart_envs.
DEFINES=(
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
