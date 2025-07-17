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


VERSION = 1.0.31
BUILD_NUMBER = 9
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
	--dart-define iosAdUnitId=ca-app-pub-3437307038833129/3136713461 \
	--dart-define androidAdUnitId=ca-app-pub-3437307038833129/6507329873 \
	--dart-define messagingSenderId=992422193970 \
	--dart-define projectId=powerbill-20793 \
	--dart-define bundleIdIosMac=ni.devotion.powerbill \
	--dart-define authDomainWebWindows=powerbill-20793.firebaseapp.com \
	--dart-define measurementIdWeb=G-MWRGVJ15N0 \
	--dart-define measurementIdWindows=G-TC998PBJX8 \
	--dart-define storageBucket=powerbill-20793.firebasestorage.app \
	--dart-define apiKeyFirebaseWindowWeb=AIzaSyDezub8Rp0xbsX25QjXYDd1zdJJXV1wkGw \
	--dart-define apiKeyFirebaseAndroid=AIzaSyBX9AyT7y81QqUIhgiFCijXJCYxgQVhAO8 \
	--dart-define apiKeyFirebaseIosMac=AIzaSyAUL3T5wvcD1sPxx9W_fWha_otf_zrnMGc \
	--dart-define appIdAndroid=1:992422193970:android:22c35640a0e4105bc9c52b \
	--dart-define appIdWeb=1:992422193970:web:c927fd23524579a4c9c52b \
	--dart-define appIdIos=1:992422193970:ios:c1099390c911649bc9c52b \
	--dart-define appIdMacos=1:992422193970:ios:c8f07a30ee6dd3f0c9c52b \
	--dart-define appIdWindows=1:992422193970:web:9df121f1244461d4c9c52b \
    --target $(TARGET)

.PHONY: apk aab ios clean

apk:
	$(FLUTTER) build apk --obfuscate --split-debug-info --release --target-platform android-arm,android-arm64  --split-per-abi $(BUILD_ARGS) --build-name=$(VERSION) --build-number=$(BUILD_NUMBER)

aab:
	$(FLUTTER) build appbundle --obfuscate --release --split-debug-info --target-platform android-arm,android-arm64 $(BUILD_ARGS) --build-name=$(VERSION) --build-number=$(BUILD_NUMBER)

ipa:
	$(FLUTTER) build ipa --release --obfuscate --split-debug-info=build/ios/symbols --export-options-plist="./ios/Runner/Info.plist" $(BUILD_ARGS) --build-name=$(VERSION) --build-number=$(BUILD_NUMBER)

clean:
	$(FLUTTER) clean
