# Entry points for this workspace.
#
# ## Release builds are not defined here
#
# They live in `tool/release.sh`, which owns the `--dart-define` list and
# refuses to start without the secrets it needs. This file used to carry its
# own copy of that list, and `packages/app/Makefile` a third, and the three
# drifted apart exactly as duplicated configuration does:
#
#   * both Makefiles still passed `baseUrl`, which nothing has read since the
#     service hosts moved to `POWERBILL_PRODUCTION_URL`, so a build made from
#     either had no backend at all;
#   * neither ever gained `supportEmail`, `appStoreId`, or, in this file, a
#     single Firebase define, so what they built now stops at launch saying
#     Firebase is not configured;
#   * both passed `iosAdUnitId` and `androidAdUnitId`, read nowhere;
#   * the two disagreed on the version, 0.1.0 here against 1.0.31 there, while
#     the pubspec said 1.0.0.
#
# On top of that `apk`, `aab` and `ios` ran `flutter build` from the workspace
# root, where there is no application to build, so none of them had worked
# since the repository became a workspace.
#
# So the list is not repeated here. `make production` calls the script, which
# owns it.
#
# The version *is* back as a constant, below, because editing it here is the
# point of having a Makefile. What made the old pair drift was not that the
# number lived in a file; it was that it lived in three files with nothing to
# show they disagreed. There is one now, and `make version` prints it beside
# the pubspec's so a divergence is one command away rather than a surprise in
# a store listing.

# The version everything here builds. Edit these two lines to bump it.
#
# They are passed to the build as --build-name and --build-number, so they win
# over `version:` in packages/app/pubspec.yaml for anything made through this
# file. The pubspec still matters for a plain `flutter run`, which is where the
# in-app version tile gets its value during development, so the two are kept
# the same, but only one of them is what ships.
#
# Overridable for a one-off without editing anything:
#   make apk BUILD_NUMBER=10
#   make production VERSION=1.1.0+1
VERSION_NAME ?= 1.2.2
BUILD_NUMBER ?= 16
VERSION      ?= $(VERSION_NAME)+$(BUILD_NUMBER)

FLUTTER := flutter
APP     := packages/app
ANDROID := $(APP)/android

# For `run` and `wear-install`; override on the command line.
FLAVOR  ?= development
WATCH   ?=

# Every package that actually has tests. Discovered rather than listed: a new
# package should not be able to join the workspace and go unmeasured, which is
# how four broken assertions once hid from a run of `packages/app` alone.
#
# Keyed on test *files*, not on a `test/` directory: `birdy_logger` has the
# directory and nothing in it, and `flutter test` treats that as an error
# rather than as zero tests.
TESTED  := $(shell find packages -path '*/test/*' -name '*_test.dart' \
             | cut -d/ -f1-2 | sort -u)

COVERAGE_DIR := $(APP)/coverage
LCOV_INFO    := $(COVERAGE_DIR)/lcov.info
# Machine output. Nothing here is hand-written, so nothing here is measured.
# The old list named `lib/face_routes.dart`, which is from another project.
EXCLUDED     := '*.g.dart' '*.drift.dart' '*.freezed.dart' '*app_localizations*'

.DEFAULT_GOAL := help
.PHONY: help check analyze test wear-test coverage coverage-open version run gen icons production production-ios production-android release release-ios release-android wearables wear wear-install wear-release watch watch-release watch-targets watch-embed apk size store-art appclip-targets video kotlin-check clean clean-coverage

help: ## Show this help
	@grep -hE '^[a-z-]+:.*?## ' $(MAKEFILE_LIST) \
	  | awk 'BEGIN{FS=":.*?## "}{printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'
	@echo
	@echo "  version $(VERSION): edit VERSION_NAME and BUILD_NUMBER at the top"
	@echo "  production and apk need POWERBILL_* in the environment"

check: analyze test wear-test ## Everything that must pass before a release: analysis and every test
	@echo "check passed"

analyze: ## Analyse every package
	$(FLUTTER) analyze

test: ## Run every package's tests, not just the app's
	@fail=0; \
	for package in $(TESTED); do \
	  printf '\033[36m%s\033[0m\n' "$$package"; \
	  (cd $$package && $(FLUTTER) test) || fail=1; \
	done; \
	exit $$fail

wear-test: ## Run the Wear OS app's unit tests and Android Lint
	cd $(ANDROID) && ./gradlew --console=plain :wear:testDevelopmentDebugUnitTest :wear:lintDevelopmentDebug

# All three steps run inside the package. The paths `flutter test --coverage`
# writes are relative to it, so a genhtml started from the root looks for
# `lib/...` at the root, does not find it, and stops on the first file.
coverage: ## Measure the app's tests and write an HTML report
	@command -v lcov >/dev/null || { echo "lcov is not installed: brew install lcov"; exit 1; }
	cd $(APP) \
	  && $(FLUTTER) test --coverage \
	  && lcov --remove coverage/lcov.info $(EXCLUDED) -o coverage/lcov.info \
	       --ignore-errors unused \
	  && genhtml coverage/lcov.info --output-directory coverage

coverage-open: coverage ## Measure, then open the report
	open $(COVERAGE_DIR)/index.html

version: ## Show the version that will be built
	@echo "makefile  $(VERSION)"
	@echo "pubspec   $$(awk '/^version:/{print $$2}' $(APP)/pubspec.yaml)"

run: ## Run the app; FLAVOR=development|staging|production (development by default)
	tool/run.sh $(FLAVOR)

gen: ## Regenerate the localizations and the Drift and API code
	cd packages/powerbill_l10n && $(FLUTTER) gen-l10n
	cd packages/local_powerbill && dart run build_runner build --delete-conflicting-outputs
	cd packages/remote_powerbill && dart run build_runner build --delete-conflicting-outputs

icons: ## Regenerate every flavor's launcher icons from assets_source/icons
	cd $(APP) && dart run icons_launcher:create --flavors development,staging,production

# Production builds, each one whole: the phone app with its watch app.
#
# `production-ios` is the ipa, with the Apple Watch app and its complication
# embedded at Payload/Runner.app/Watch. A companion watch app is not a separate
# submission and has no ipa of its own, so this is the only way it ships, and
# the build fails rather than finishes if the ipa turns out not to contain it.
#
# `production-android` is two bundles for the one Play listing: the phone app,
# and the Wear OS app for the Wear OS form factor. Both are built at the same
# version and checked to pair (tool/check_bundles.sh) before it finishes.
#
# Both obfuscate, keep their symbols under build/symbols/$(VERSION), and upload
# them to Crashlytics.
production: ## Build everything for both stores at $(VERSION): ipa, phone and Wear OS bundles
	tool/release.sh $(VERSION)

production-ios: ## Build the ipa at $(VERSION): iPhone app with the Apple Watch app inside
	tool/release.sh $(VERSION) ios

production-android: ## Build both Play bundles at $(VERSION): phone app and Wear OS app
	tool/release.sh $(VERSION) android

# The names these had before. Kept so they still work, left out of the help.
release: production
release-ios: production-ios
release-android: production-android

# The watch apps on their own.
#
# Neither is ever released alone: each goes out with the phone app of the same
# version, which is what the production targets above build. These are for
# working on a watch app, and for checking that one still builds for release
# without waiting for the phone app to build first.

wearables: wear-release watch-release ## Build both watch apps for release at $(VERSION), without the phone apps

wear: ## Build the development Wear OS app
	cd $(ANDROID) && ./gradlew --console=plain :wear:assembleDevelopmentDebug

wear-install: wear ## Install it on a watch; WATCH=<adb serial> when more than one device is connected
	adb $(if $(WATCH),-s $(WATCH)) install -r $(APP)/build/wear/outputs/apk/development/debug/wear-development-debug.apk

wear-release: ## Build the production Wear OS bundle at $(VERSION), signed, without the phone bundle
	tool/wear_release.sh $(VERSION)
	@echo "wear  $(APP)/build/wear/outputs/bundle/productionRelease/wear-production-release.aab"

watch: ## Compile the Apple Watch app and its complication for the simulator
	cd $(APP)/ios && xcodebuild -project Runner.xcodeproj \
		-target PowerbillWatch -configuration Debug-development \
		-sdk watchsimulator build
	cd $(APP)/ios && xcodebuild -project Runner.xcodeproj \
		-target PowerbillComplication -configuration Debug-development \
		-sdk watchsimulator build

# For the device, in the production configuration, at $(VERSION), and unsigned:
# what is signed and shipped is the copy inside the ipa, which
# `production-ios` builds. This is the same code compiled the way it will be,
# so a watch-only change can be checked for release in a minute or two.
watch-release: ## Compile the Apple Watch app and its complication for release at $(VERSION)
	for target in PowerbillWatch PowerbillComplication; do \
	  (cd $(APP)/ios && xcodebuild -project Runner.xcodeproj -quiet \
	    -target $$target -configuration Release-production -sdk watchos \
	    MARKETING_VERSION=$(VERSION_NAME) CURRENT_PROJECT_VERSION=$(BUILD_NUMBER) \
	    CODE_SIGNING_ALLOWED=NO build) || exit 1; \
	done
	@echo "watch  $(APP)/ios/build/Release-production-watchos/PowerBill.app"

watch-targets: ## Recreate the Apple Watch targets, not embedded in the phone app
	ruby tool/watch_targets.rb

watch-embed: ## Recreate them and put the Apple Watch app inside the phone app
	ruby tool/watch_targets.rb --embed

apk: ## Build a sideloadable release APK at $(VERSION)
	tool/apk.sh $(VERSION)

size: ## Build the shipping release and report what takes the space
	tool/size.sh $(VERSION)

store-art: ## Regenerate the App Store screenshots and artwork
	python3 tool/store_art.py
	python3 tool/store_header.py

appclip-targets: ## Recreate the App Clip target and embed it in the phone app
	ruby tool/appclip_targets.rb

video: ## Record the App Review walkthrough on a booted simulator
	tool/video.sh

kotlin-check: ## Say whether the Built-in Kotlin migration is unblocked yet
	@tool/kotlin_ready.sh

clean-coverage: ## Remove the coverage report
	rm -rf $(COVERAGE_DIR)

# `clean` used to be declared twice in this file. Make takes the last recipe
# and warns about the first, so removing the coverage report never happened.
clean: clean-coverage ## Remove build output and the coverage report
	cd $(APP) && $(FLUTTER) clean
