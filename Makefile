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
#   * neither ever gained `supportEmail`, `appStoreId`, or — in this file — a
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
# So the list is not repeated here. `make release` calls the script, which
# takes its version as an argument rather than as a constant — which is what
# kept it from drifting the way these did.

FLUTTER := flutter
APP     := packages/app

# Every package that actually has tests. Discovered rather than listed: a new
# package should not be able to join the workspace and go unmeasured, which is
# how four broken assertions once hid from a run of `packages/app` alone.
#
# Keyed on test *files*, not on a `test/` directory — `birdy_logger` has the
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
.PHONY: help analyze test coverage coverage-open release apk clean clean-coverage

help: ## Show this help
	@grep -hE '^[a-z-]+:.*?## ' $(MAKEFILE_LIST) \
	  | awk 'BEGIN{FS=":.*?## "}{printf "  \033[36m%-16s\033[0m %s\n", $$1, $$2}'
	@echo
	@echo "  make release VERSION=1.0.1+2   (needs POWERBILL_* in the environment)"

analyze: ## Analyse every package
	$(FLUTTER) analyze

test: ## Run every package's tests, not just the app's
	@fail=0; \
	for package in $(TESTED); do \
	  printf '\033[36m%s\033[0m\n' "$$package"; \
	  (cd $$package && $(FLUTTER) test) || fail=1; \
	done; \
	exit $$fail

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

release: ## Build the app bundle and the IPA. Pass VERSION=x.y.z+n
	@test -n "$(VERSION)" || { echo "usage: make release VERSION=1.0.1+2"; exit 1; }
	tool/release.sh $(VERSION)

apk: ## Build a sideloadable release APK. Pass VERSION=x.y.z+n
	@test -n "$(VERSION)" || { echo "usage: make apk VERSION=1.0.1+2"; exit 1; }
	tool/apk.sh $(VERSION)

clean-coverage: ## Remove the coverage report
	rm -rf $(COVERAGE_DIR)

# `clean` used to be declared twice in this file. Make takes the last recipe
# and warns about the first, so removing the coverage report never happened.
clean: clean-coverage ## Remove build output and the coverage report
	cd $(APP) && $(FLUTTER) clean
