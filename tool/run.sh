#!/usr/bin/env bash
#
# Runs the app on a connected device or simulator, in one flavor.
#
#   tool/run.sh                    development, the default
#   tool/run.sh production         the production flavor, against production
#   tool/run.sh staging <device>   a flavor on one device, by flutter's id
#
# The defines come from tool/defines.sh, the same list a release is built
# with, so a run never differs from a build by a forgotten define.

set -euo pipefail

FLAVOR="${1:-development}"
DEVICE="${2:-}"

case "$FLAVOR" in
  development | staging | production) ;;
  *)
    echo "unknown flavor '$FLAVOR': use development, staging or production" >&2
    exit 1
    ;;
esac

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=tool/defines.sh
source "$ROOT/tool/defines.sh"
signing_defines debug

cd "$ROOT/packages/app"
args=(run --flavor "$FLAVOR" -t "lib/main_$FLAVOR.dart" "${DEFINES[@]}")
if [[ -n "$DEVICE" ]]; then
  args+=(-d "$DEVICE")
fi
flutter "${args[@]}"
