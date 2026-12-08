# The build's --dart-define list. Sourced, never run.
#
# There were four copies of this once: here, and in two Makefiles, and in the
# IDE launch configurations. The Makefile pair drifted so far that neither
# could produce a working build: they still passed `baseUrl`, dead since the
# service hosts moved to POWERBILL_PRODUCTION_URL, and never gained
# `supportEmail` or the Firebase defines. They are gone. This is the list.
#
# Populates DEFINES for the caller. Sourcing it twice is harmless.
#
# The launch configurations under .vscode are still a separate copy, because
# they have to be JSON that an editor reads without a shell. They carry the
# development hosts rather than these, so they diverge by design rather than
# by neglect, but a define added here usually wants adding there too.

# Sourced, not run: executing it would validate the environment, build the
# array and exit, achieving nothing while looking like it worked.
(return 0 2>/dev/null) || {
  echo "tool/defines.sh is meant to be sourced, not executed" >&2
  exit 1
}

# A `.env` beside the repo, if there is one, so the values are set once rather
# than exported into every shell that ever builds. Git ignores it; `.env.example`
# is the copy that is checked in and says what belongs in it.
#
# Read rather than sourced. Sourcing runs whatever is in the file, and a build
# script quietly executing an untracked file in the working directory is a
# larger promise than "reads some settings". Only NAME=value lines are taken.
#
# The real environment wins, so CI setting a variable is not overridden by a
# stale file someone forgot on their machine.
POWERBILL_ENV_FILE="${POWERBILL_ENV_FILE:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/.env}"
if [[ -f "$POWERBILL_ENV_FILE" ]]; then
  while IFS='=' read -r key value; do
    [[ "$key" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]] || continue
    [[ -n "${!key:-}" ]] && continue
    # Strip one layer of surrounding quotes, which people write out of habit.
    value="${value%$'\r'}"
    [[ "$value" == \"*\" || "$value" == \'*\' ]] && value="${value:1:${#value}-2}"
    export "$key=$value"
  done < "$POWERBILL_ENV_FILE"
fi

# Everything the build should not carry in source comes from the environment.
# A missing one fails here rather than producing a binary pointed nowhere.
: "${POWERBILL_PRODUCTION_URL:?set it in .env (see .env.example) or export it}"
: "${POWERBILL_SUPPORT_EMAIL:?set it in .env (see .env.example) or export it}"

# POWERBILL_STAGING_URL is deliberately absent. A release build resolves to
# production whatever it is told, so passing the staging host would only bake
# an unreachable hostname into the shipped binary. See packages/dart_envs.
DEFINES=(
  --dart-define POWERBILL_PRODUCTION_URL="$POWERBILL_PRODUCTION_URL"
  --dart-define supportEmail="$POWERBILL_SUPPORT_EMAIL"
  # The live App Store listing. Public, so it has a default here rather than
  # depending on a .env that a release machine might not have: without it the
  # update check and the rate fallback are silently off on iOS.
  --dart-define appStoreId="${POWERBILL_APP_STORE_ID:-6746050040}"
  --dart-define databaseName=powerbill.db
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

# Signing is not in DEFINES itself, because which key a build gets depends on
# what the build is for. A release signs with the production key from .env;
# everything else signs with the development key in .signing.dev.json, the
# same file the editor's launch configurations read. The production key never
# reaches a debug build, not even unused: dart-defines travel into the Xcode
# build environment, where a debug build on someone's machine is exactly where
# a key should not be.
#
# Appends the signing defines for a build of [kind], release or debug.
signing_defines() {
  local kind="$1"
  if [[ "$kind" == debug ]]; then
    local dev_file
    dev_file="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)/.signing.dev.json"
    if [[ -f "$dev_file" ]]; then
      DEFINES+=(--dart-define-from-file="$dev_file")
    else
      echo "warning: no .signing.dev.json, so this run will not sign requests" >&2
    fi
    return 0
  fi
  if [[ -z "${POWERBILL_APP_SIGNING_KEY:-}" ]]; then
    if [[ "${POWERBILL_ALLOW_UNSIGNED:-}" == 1 ]]; then
      echo "warning: POWERBILL_APP_SIGNING_KEY unset, so this build will not sign requests" >&2
      return 0
    fi
    echo "POWERBILL_APP_SIGNING_KEY is unset, and a release without it is locked out once" >&2
    echo "the API enforces signatures. Set it in .env, or POWERBILL_ALLOW_UNSIGNED=1." >&2
    return 1
  fi
  if [[ "${POWERBILL_APP_SIGNING_KEY_ID:-}" != prod ]]; then
    echo "a release signs with the production key only, and POWERBILL_APP_SIGNING_KEY_ID" >&2
    echo "is '${POWERBILL_APP_SIGNING_KEY_ID:-}', not 'prod'" >&2
    return 1
  fi
  DEFINES+=(
    --dart-define "appSigningKey=$POWERBILL_APP_SIGNING_KEY"
    --dart-define appSigningKeyId=prod
  )
}

# Turns `1.0.1+2` into the two flags Flutter wants, in VERSION_ARGS.
#
# Both scripts take a version and neither used to pass it on: the argument only
# named the symbols directory, while the build quietly took its version from
# pubspec.yaml. So `tool/release.sh 2.0.0+5` filed the symbols for a binary
# that called itself 1.0.0+1, and a crash report from the store would have been
# matched against the wrong file, the exact failure the script's own header
# warns about.
version_args() {
  local version="$1"
  VERSION_ARGS=(--build-name="${version%%+*}")
  [[ "$version" == *+* ]] && VERSION_ARGS+=(--build-number="${version#*+}")
  return 0
}
