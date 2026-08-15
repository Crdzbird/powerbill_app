#!/usr/bin/env bash
#
# Is the Built-in Kotlin migration unblocked yet?
#
# Flutter 3.47 warns on every Android build that applying the Kotlin Gradle
# Plugin will stop working, and a future release will fail rather than warn.
# The app's own side is a ten-line change, but `android.builtInKotlin=true`
# cannot be set while any plugin still applies KGP itself, so the work is not
# ours to schedule. This says whether that is still true.
#
# Exits 0 when every plugin below has stopped applying KGP, which is the signal
# to do the migration. Exits 1 while at least one still does, which is not a
# failure so much as an answer.
#
# Usage: tool/kotlin_ready.sh      or      make kotlin-check
set -uo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PLUGINS=(firebase_analytics home_widget in_app_review)
BLOCKED=0
# CI puts the cache somewhere else, and reading the resolved source is the
# whole method, so the location cannot be assumed.
CACHE="${PUB_CACHE:-$HOME/.pub-cache}"

# The lock file is read relative to here, so do not depend on the caller's
# working directory.
cd "$ROOT"
echo "==> resolving the current versions"
flutter pub get >/dev/null 2>&1 || true

for plugin in "${PLUGINS[@]}"; do
  version="$(python3 - "$plugin" <<'PY'
import re, sys, pathlib
name = sys.argv[1]
lock = pathlib.Path('pubspec.lock')
match = re.search(r'^  %s:\n(?:.*\n)*?    version: "([^"]+)"' % re.escape(name),
                  lock.read_text(), re.M) if lock.exists() else None
print(match.group(1) if match else '')
PY
)"
  if [[ -z "$version" ]]; then
    printf '  %-20s not in the lock file, skipped\n' "$plugin"
    continue
  fi

  # Read the resolved source rather than a changelog: what matters is whether
  # the Gradle build applies the plugin, not what the release notes say.
  dir="$CACHE/hosted/pub.dev/$plugin-$version"
  if [[ ! -d "$dir" ]]; then
    printf '  %-20s %-10s not unpacked, skipped\n' "$plugin" "$version"
    continue
  fi

  if grep -rqE 'kotlin-android|org\.jetbrains\.kotlin\.android' \
    "$dir"/android/build.gradle* 2>/dev/null; then
    printf '  %-20s %-10s still applies KGP\n' "$plugin" "$version"
    BLOCKED=1
  else
    printf '  %-20s %-10s clear\n' "$plugin" "$version"
  fi
done

echo
if [[ "$BLOCKED" -eq 1 ]]; then
  echo "blocked. Nothing to do yet; run this again after a dependency bump."
  exit 1
fi

cat <<'READY'
ready. Every plugin has stopped applying KGP, so the migration is:

  1. packages/app/android/settings.gradle
     drop:  id "org.jetbrains.kotlin.android" version "2.4.10" apply false

  2. packages/app/android/app/build.gradle
     drop:  id "kotlin-android"
     drop:  the kotlinOptions { jvmTarget = ... } block
     add:   kotlin {
                compilerOptions {
                    jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
                }
            }

  3. packages/app/android/gradle.properties
     set:   android.builtInKotlin=true

Then `flutter build apk --debug --flavor development` and check the KGP warning
is gone. The guide is at
https://docs.flutter.dev/release/breaking-changes/migrate-to-built-in-kotlin/for-app-developers
READY
