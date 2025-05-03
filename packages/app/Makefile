# Makefile for Flutter test coverage

# Variables
COVERAGE_DIR=coverage
LCOV_INFO=$(COVERAGE_DIR)/lcov.info
OUTPUT_DIR=$(COVERAGE_DIR)
EXCLUDED_FILES= 'lib/face_routes.dart' '*.g.dart' '*.model.dart'

# Targets
.PHONY: all coverage clean open

all: coverage open

coverage:
	flutter test --coverage
	lcov --remove $(LCOV_INFO) $(EXCLUDED_FILES) -o $(LCOV_INFO)
	genhtml $(LCOV_INFO) --output=$(OUTPUT_DIR)

clean:
	rm -rf $(COVERAGE_DIR)

open:
	open $(COVERAGE_DIR)/index.html


VERSION = 0.1.0
BUILD_NUMBER = 1
FLUTTER := flutter
FLAVOR := production
TARGET := lib/main_production.dart
BUILD_ARGS := \
    --flavor $(FLAVOR) \
    --dart-define baseUrl=https://powerbillnotifier-107188077452.europe-southwest1.run.app \
    --dart-define databaseName=powerbill.db \
    --dart-define onesignalApiKey=8db8f333-48b7-4346-a7b6-f3af1ec88239 \
	--dart-define notificationId=b364d8ab8a7610f4bda6fa8be8390cfb6c91be1c8ce7317f98e8cfed3fd02e5c \
	--dart-define notificationChannel=PowerBillNotifier \
	--dart-define notificationChannelDescription=Power Bill Channel Reminder \
	--dart-define debug=false \
    --target $(TARGET)

.PHONY: apk aab ios clean

apk:
	$(FLUTTER) build apk --obfuscate --split-debug-info --release --target-platform android-arm,android-arm64  --split-per-abi $(BUILD_ARGS) --build-name=$(VERSION) --build-number=$(BUILD_NUMBER)

aab:
	$(FLUTTER) build appbundle --obfuscate --release --split-debug-info --target-platform android-arm,android-arm64 $(BUILD_ARGS) --build-name=$(VERSION) --build-number=$(BUILD_NUMBER)

ios:
	$(FLUTTER) build ipa --release --obfuscate --split-debug-info=build/ios/symbols --export-options-plist="./ios/Runner/Info.plist" $(BUILD_ARGS) --build-name=$(VERSION) --build-number=$(BUILD_NUMBER)

clean:
	$(FLUTTER) clean
