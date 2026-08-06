# Forwards to the workspace root.
#
# This was a near-copy of the root Makefile, and the two had drifted: this one
# claimed version 1.0.31 against the root's 0.1.0 while the pubspec said 1.0.0,
# and it carried its own `--dart-define` list which still passed `baseUrl` —
# read by nothing since the service hosts moved to `POWERBILL_PRODUCTION_URL` —
# alongside two advertising ids read by nothing at all. Its release targets are
# gone; `tool/release.sh` owns that list now, and owns it once.
#
# Kept as a forwarder rather than deleted so that `make test` still does the
# right thing from inside the package, which is where you are when you have
# just changed something here.

MAKEFLAGS += --no-print-directory
ROOT := ../..

.PHONY: help analyze test coverage version release apk clean clean-coverage coverage-open

help analyze test coverage version release apk clean clean-coverage coverage-open:
	@$(MAKE) -C $(ROOT) $@ $(if $(VERSION),VERSION=$(VERSION)) $(if $(BUILD_NUMBER),BUILD_NUMBER=$(BUILD_NUMBER))

%:
	@$(MAKE) -C $(ROOT) $@
