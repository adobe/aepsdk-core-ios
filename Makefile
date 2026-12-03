# Variables
CURR_DIR := ${CURDIR}
PROJECT_NAME = AEPCore
AEPCORE_TARGET_NAME = AEPCore
AEPSERVICES_TARGET_NAME = AEPServices
AEPLIFECYCLE_TARGET_NAME = AEPLifecycle
AEPIDENTITY_TARGET_NAME = AEPIdentity
AEPSIGNAL_TARGET_NAME = AEPSignal
AEPRULESENGINE_TARGET_NAME = AEPRulesEngine
AEPINTEGRATION_TEST_TARGET_NAME = AEPIntegrationTests

# AEPRulesEngine is built from source as a framework target in AEPCore.xcodeproj (for the release XCFrameworks).
# Its version is the minimum version declared in Package.swift; `make setup-deps` clones that tag into .deps/.
RULES_ENGINE_VERSION ?= $(shell sed -nE 's/.*aepsdk-rulesengine-ios.git".*from: "([0-9.]+)".*/\1/p' Package.swift)
RULES_ENGINE_DIR = .deps/aepsdk-rulesengine-ios

# SPM-based test project (tests + private fixtures; AEPTestUtils comes from aepsdk-testutils-ios)
TEST_PROJECT = TestApps/AEPCoreSPMTests/AEPCoreSPMTests.xcodeproj
TEST_DERIVED_DATA ?= build/out
AEPCORE_TEST_SCHEME = AEPCoreTests
AEPSERVICES_TEST_SCHEME = AEPServicesTests
AEPLIFECYCLE_TEST_SCHEME = AEPLifecycleTests
AEPIDENTITY_TEST_SCHEME = AEPIdentityTests
AEPSIGNAL_TEST_SCHEME = AEPSignalTests
ALL_TESTS_SCHEME = AEPCoreSPMTests-All

SIMULATOR_ARCHIVE_PATH = ./build/ios_simulator.xcarchive/Products/Library/Frameworks/
TVOS_SIMULATOR_ARCHIVE_PATH = ./build/tvos_simulator.xcarchive/Products/Library/Frameworks/
SIMULATOR_ARCHIVE_DSYM_PATH = $(CURR_DIR)/build/ios_simulator.xcarchive/dSYMs/
TVOS_SIMULATOR_ARCHIVE_DSYM_PATH = $(CURR_DIR)/build/tvos_simulator.xcarchive/dSYMs/
IOS_ARCHIVE_PATH = ./build/ios.xcarchive/Products/Library/Frameworks/
TVOS_ARCHIVE_PATH = ./build/tvos.xcarchive/Products/Library/Frameworks/
IOS_ARCHIVE_DSYM_PATH = $(CURR_DIR)/build/ios.xcarchive/dSYMs/
TVOS_ARCHIVE_DSYM_PATH = $(CURR_DIR)/build/tvos.xcarchive/dSYMs/
NC='\033[0m'
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'

# CI variables - using values with defaults
IOS_DEVICE_NAME ?= iPhone 18 Pro
# If OS version is not specified, uses the first device name match in the list of available simulators
IOS_VERSION ?= 27.0
ifeq ($(strip $(IOS_VERSION)),)
    IOS_DESTINATION = "platform=iOS Simulator,name=$(IOS_DEVICE_NAME)"
else
    IOS_DESTINATION = "platform=iOS Simulator,name=$(IOS_DEVICE_NAME),OS=$(IOS_VERSION)"
endif

TVOS_DEVICE_NAME ?= Apple TV 4K (3rd generation)
# If OS version is not specified, uses the first device name match in the list of available simulators
TVOS_VERSION ?= 27.0
ifeq ($(strip $(TVOS_VERSION)),)
	TVOS_DESTINATION = "platform=tvOS Simulator,name=$(TVOS_DEVICE_NAME)"
else
	TVOS_DESTINATION = "platform=tvOS Simulator,name=$(TVOS_DEVICE_NAME),OS=$(TVOS_VERSION)"
endif

# Targets - test

aep-core-unit-test:
	@echo "######################################################################"
	@echo "### Unit Testing AEPCore"
	@echo "######################################################################"
	rm -rf build/$(AEPCORE_TARGET_NAME)-ios.xcresult
	xcodebuild test -project $(TEST_PROJECT) -scheme $(AEPCORE_TEST_SCHEME) -destination $(IOS_DESTINATION) -derivedDataPath $(TEST_DERIVED_DATA) -resultBundlePath build/$(AEPCORE_TARGET_NAME)-ios.xcresult -enableCodeCoverage YES
aep-core-tvos-unit-test:
	@echo "######################################################################"
	@echo "### Unit Testing AEPCore on tvOS"
	@echo "######################################################################"
	rm -rf build/$(AEPCORE_TARGET_NAME)-tvos.xcresult
	xcodebuild test -project $(TEST_PROJECT) -scheme $(AEPCORE_TEST_SCHEME) -destination $(TVOS_DESTINATION) -derivedDataPath $(TEST_DERIVED_DATA) -resultBundlePath build/$(AEPCORE_TARGET_NAME)-tvos.xcresult -enableCodeCoverage YES
aep-services-unit-test:
	@echo "######################################################################"
	@echo "### Unit Testing AEPServices"
	@echo "######################################################################"
	rm -rf build/$(AEPSERVICES_TARGET_NAME)-ios.xcresult
	xcodebuild test -project $(TEST_PROJECT) -scheme $(AEPSERVICES_TEST_SCHEME) -destination $(IOS_DESTINATION) -derivedDataPath $(TEST_DERIVED_DATA) -resultBundlePath build/$(AEPSERVICES_TARGET_NAME)-ios.xcresult -enableCodeCoverage YES
aep-services-tvos-unit-test:
	@echo "######################################################################"
	@echo "### Unit Testing AEPServices on tvOS"
	@echo "######################################################################"
	rm -rf build/$(AEPSERVICES_TARGET_NAME)-tvos.xcresult
	xcodebuild test -project $(TEST_PROJECT) -scheme $(AEPSERVICES_TEST_SCHEME) -destination $(TVOS_DESTINATION) -derivedDataPath $(TEST_DERIVED_DATA) -resultBundlePath build/$(AEPSERVICES_TARGET_NAME)-tvos.xcresult -enableCodeCoverage YES
aep-lifecycle-unit-test:
	@echo "######################################################################"
	@echo "### Unit Testing AEPLifecycle"
	@echo "######################################################################"
	rm -rf build/$(AEPLIFECYCLE_TARGET_NAME)-ios.xcresult
	xcodebuild test -project $(TEST_PROJECT) -scheme $(AEPLIFECYCLE_TEST_SCHEME) -destination $(IOS_DESTINATION) -derivedDataPath $(TEST_DERIVED_DATA) -resultBundlePath  build/$(AEPLIFECYCLE_TARGET_NAME)-ios.xcresult -enableCodeCoverage YES
aep-lifecycle-tvos-unit-test:
	@echo "######################################################################"
	@echo "### Unit Testing AEPLifecycle on tvOS"
	@echo "######################################################################"
	rm -rf build/$(AEPLIFECYCLE_TARGET_NAME)-tvos.xcresult
	xcodebuild test -project $(TEST_PROJECT) -scheme $(AEPLIFECYCLE_TEST_SCHEME) -destination $(TVOS_DESTINATION) -derivedDataPath $(TEST_DERIVED_DATA) -resultBundlePath  build/$(AEPLIFECYCLE_TARGET_NAME)-tvos.xcresult -enableCodeCoverage YES
aep-identity-unit-test:
	@echo "######################################################################"
	@echo "### Unit Testing AEPIdentity"
	@echo "######################################################################"
	rm -rf build/$(AEPIDENTITY_TARGET_NAME)-ios.xcresult
	xcodebuild test -project $(TEST_PROJECT) -scheme $(AEPIDENTITY_TEST_SCHEME) -destination $(IOS_DESTINATION) -derivedDataPath $(TEST_DERIVED_DATA) -resultBundlePath build/$(AEPIDENTITY_TARGET_NAME)-ios.xcresult -enableCodeCoverage YES
aep-identity-tvos-unit-test:
	@echo "######################################################################"
	@echo "### Unit Testing AEPIdentity on tvOS"
	@echo "######################################################################"
	rm -rf build/$(AEPIDENTITY_TARGET_NAME)-tvos.xcresult
	xcodebuild test -project $(TEST_PROJECT) -scheme $(AEPIDENTITY_TEST_SCHEME) -destination $(TVOS_DESTINATION) -derivedDataPath $(TEST_DERIVED_DATA) -resultBundlePath build/$(AEPIDENTITY_TARGET_NAME)-tvos.xcresult -enableCodeCoverage YES
aep-signal-unit-test:
	@echo "######################################################################"
	@echo "### Unit Testing AEPSignal"
	@echo "######################################################################"
	rm -rf build/$(AEPSIGNAL_TARGET_NAME)-ios.xcresult
	xcodebuild test -project $(TEST_PROJECT) -scheme $(AEPSIGNAL_TEST_SCHEME) -destination $(IOS_DESTINATION) -derivedDataPath $(TEST_DERIVED_DATA) -resultBundlePath build/$(AEPSIGNAL_TARGET_NAME)-ios.xcresult -enableCodeCoverage YES
aep-signal-tvos-unit-test:
	@echo "######################################################################"
	@echo "### Unit Testing AEPSignal on tvOS"
	@echo "######################################################################"
	rm -rf build/$(AEPSIGNAL_TARGET_NAME)-tvos.xcresult
	xcodebuild test -project $(TEST_PROJECT) -scheme $(AEPSIGNAL_TEST_SCHEME) -destination $(TVOS_DESTINATION) -derivedDataPath $(TEST_DERIVED_DATA) -resultBundlePath build/$(AEPSIGNAL_TARGET_NAME)-tvos.xcresult -enableCodeCoverage YES

unit-test-all: aep-core-unit-test aep-core-tvos-unit-test aep-services-unit-test aep-services-tvos-unit-test aep-lifecycle-unit-test aep-lifecycle-tvos-unit-test aep-identity-unit-test aep-identity-tvos-unit-test aep-signal-unit-test aep-signal-tvos-unit-test

integration-test:
	@echo "######################################################################"
	@echo "### Integration Testing iOS"
	@echo "######################################################################"
	xcodebuild test -project $(TEST_PROJECT) -scheme $(AEPINTEGRATION_TEST_TARGET_NAME) -destination $(IOS_DESTINATION) -derivedDataPath $(TEST_DERIVED_DATA) -enableCodeCoverage YES

test-all:
	@echo "######################################################################"
	@echo "### Running all test targets (iOS)"
	@echo "######################################################################"
	rm -rf build/$(ALL_TESTS_SCHEME)-ios.xcresult
	xcodebuild test -project $(TEST_PROJECT) -scheme $(ALL_TESTS_SCHEME) -destination $(IOS_DESTINATION) -derivedDataPath $(TEST_DERIVED_DATA) -resultBundlePath build/$(ALL_TESTS_SCHEME)-ios.xcresult -enableCodeCoverage YES

test-all-tvos:
	@echo "######################################################################"
	@echo "### Running all test targets (tvOS)"
	@echo "######################################################################"
	rm -rf build/$(ALL_TESTS_SCHEME)-tvos.xcresult
	xcodebuild test -project $(TEST_PROJECT) -scheme $(ALL_TESTS_SCHEME) -destination $(TVOS_DESTINATION) -derivedDataPath $(TEST_DERIVED_DATA) -resultBundlePath build/$(ALL_TESTS_SCHEME)-tvos.xcresult -enableCodeCoverage YES

# Standard test target names used by the shared aepsdk-commons SPM workflow (ios-spm-build-and-test.yml).
# Core's functional tests live inside the per module test bundles, so the functional targets are no-ops.
unit-test-ios: aep-core-unit-test aep-services-unit-test aep-lifecycle-unit-test aep-identity-unit-test aep-signal-unit-test

unit-test-tvos: aep-core-tvos-unit-test aep-services-tvos-unit-test aep-lifecycle-tvos-unit-test aep-identity-tvos-unit-test aep-signal-tvos-unit-test

functional-test-ios functional-test-tvos:
	@echo "Core functional tests run as part of unit-test-ios / unit-test-tvos."

integration-test-ios: integration-test

integration-test-tvos: integration-tvos-test

check-test-setup:
	(sh ./Script/check-test-setup.sh)

SAMPLE_APPS_PROJECT = TestApps/AEPCoreTestApp.xcodeproj

# Builds every sample app (iOS and tvOS) and the UI test bundles of the sample app project.
build-sample-apps:
	@echo "######################################################################"
	@echo "### Building sample apps (SPM)"
	@echo "######################################################################"
	for scheme in TestApp_Swift TestApp_Objc E2E_Swift PerformanceApp; do \
		xcodebuild build -project $(SAMPLE_APPS_PROJECT) -scheme $$scheme -destination "generic/platform=iOS Simulator" -derivedDataPath $(TEST_DERIVED_DATA) CODE_SIGNING_ALLOWED=NO || exit 1; \
	done
	for scheme in "TestApp_Swift (tvOS)" "TestApp_Objc (tvOS)"; do \
		xcodebuild build -project $(SAMPLE_APPS_PROJECT) -scheme "$$scheme" -destination "generic/platform=tvOS Simulator" -derivedDataPath $(TEST_DERIVED_DATA) CODE_SIGNING_ALLOWED=NO || exit 1; \
	done
	for scheme in E2E_SwiftUITests PerformanceTests; do \
		xcodebuild build-for-testing -project $(SAMPLE_APPS_PROJECT) -scheme $$scheme -destination "generic/platform=iOS Simulator" -derivedDataPath $(TEST_DERIVED_DATA) CODE_SIGNING_ALLOWED=NO || exit 1; \
	done

# Builds the SDK framework targets in Swift 6 language mode. AEPCORE_SWIFT_VERSION is only read by
# the AEPCore, AEPServices, AEPIdentity, AEPLifecycle and AEPSignal targets, so AEPRulesEngine keeps its own mode.
build-swift6: setup-deps
	xcodebuild build -project AEPCore.xcodeproj -scheme AEP-All -destination "generic/platform=iOS Simulator" -derivedDataPath $(TEST_DERIVED_DATA)-swift6 AEPCORE_SWIFT_VERSION=6.0
	xcodebuild build -project AEPCore.xcodeproj -scheme AEP-All -destination "generic/platform=tvOS Simulator" -derivedDataPath $(TEST_DERIVED_DATA)-swift6 AEPCORE_SWIFT_VERSION=6.0

# Compiles a Swift 6 consumer that calls the public completion handler APIs from @MainActor code.
test-swift6-consumer:
	(sh ./Script/test-swift6-consumer.sh)

# Verifies the package still builds with the minimum supported toolchain (run on Xcode 15.4 in CI).
# Uses `swift build` because `xcodebuild -scheme` opens AEPCore.xcodeproj when it sits next to Package.swift,
# and that project uses a file format Xcode 15 cannot read.
build-min-toolchain:
	swift build --scratch-path build/min-toolchain-ios --sdk "$$(xcrun --sdk iphonesimulator --show-sdk-path)" --triple arm64-apple-ios15.0-simulator
	swift build --scratch-path build/min-toolchain-tvos --sdk "$$(xcrun --sdk appletvsimulator --show-sdk-path)" --triple arm64-apple-tvos15.0-simulator

integration-tvos-test:
	@echo "######################################################################"
	@echo "### Integration Testing tvOS"
	@echo "######################################################################"
	xcodebuild test -project $(TEST_PROJECT) -scheme $(AEPINTEGRATION_TEST_TARGET_NAME) -destination $(TVOS_DESTINATION) -derivedDataPath $(TEST_DERIVED_DATA) -enableCodeCoverage YES

setup-deps:
	@if [ "$$(git -C $(RULES_ENGINE_DIR) describe --tags --exact-match 2>/dev/null)" != "$(RULES_ENGINE_VERSION)" ]; then \
		rm -rf $(RULES_ENGINE_DIR); \
		git clone --quiet --depth 1 --branch $(RULES_ENGINE_VERSION) https://github.com/adobe/aepsdk-rulesengine-ios.git $(RULES_ENGINE_DIR); \
	fi
	@echo "AEPRulesEngine $(RULES_ENGINE_VERSION) sources: $(RULES_ENGINE_DIR)"

# Targets - archive

archive: setup-deps _archive

archive-ios: setup-deps _archive-ios

ci-archive: archive

ci-archive-ios: archive-ios

_archive: clean build-ios build-tvos
	xcodebuild -create-xcframework -framework $(SIMULATOR_ARCHIVE_PATH)$(AEPSERVICES_TARGET_NAME).framework -debug-symbols "$(SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPSERVICES_TARGET_NAME).framework.dSYM" \
	-framework $(TVOS_SIMULATOR_ARCHIVE_PATH)$(AEPSERVICES_TARGET_NAME).framework -debug-symbols "$(TVOS_SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPSERVICES_TARGET_NAME).framework.dSYM" \
	-framework $(IOS_ARCHIVE_PATH)$(AEPSERVICES_TARGET_NAME).framework -debug-symbols "$(IOS_ARCHIVE_DSYM_PATH)$(AEPSERVICES_TARGET_NAME).framework.dSYM" \
	-framework $(TVOS_ARCHIVE_PATH)$(AEPSERVICES_TARGET_NAME).framework -debug-symbols "$(TVOS_ARCHIVE_DSYM_PATH)$(AEPSERVICES_TARGET_NAME).framework.dSYM" -output ./build/$(AEPSERVICES_TARGET_NAME).xcframework
	xcodebuild -create-xcframework -framework $(SIMULATOR_ARCHIVE_PATH)$(AEPCORE_TARGET_NAME).framework -debug-symbols "$(SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPCORE_TARGET_NAME).framework.dSYM" \
	-framework $(TVOS_SIMULATOR_ARCHIVE_PATH)$(AEPCORE_TARGET_NAME).framework -debug-symbols "$(TVOS_SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPCORE_TARGET_NAME).framework.dSYM" \
	-framework $(IOS_ARCHIVE_PATH)$(AEPCORE_TARGET_NAME).framework -debug-symbols "$(IOS_ARCHIVE_DSYM_PATH)$(AEPCORE_TARGET_NAME).framework.dSYM" \
	-framework $(TVOS_ARCHIVE_PATH)$(AEPCORE_TARGET_NAME).framework -debug-symbols "$(TVOS_ARCHIVE_DSYM_PATH)$(AEPCORE_TARGET_NAME).framework.dSYM" -output ./build/$(AEPCORE_TARGET_NAME).xcframework
	xcodebuild -create-xcframework -framework $(SIMULATOR_ARCHIVE_PATH)$(AEPLIFECYCLE_TARGET_NAME).framework -debug-symbols "$(SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPLIFECYCLE_TARGET_NAME).framework.dSYM" \
	-framework $(TVOS_SIMULATOR_ARCHIVE_PATH)$(AEPLIFECYCLE_TARGET_NAME).framework -debug-symbols "$(TVOS_SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPLIFECYCLE_TARGET_NAME).framework.dSYM" \
	-framework $(IOS_ARCHIVE_PATH)$(AEPLIFECYCLE_TARGET_NAME).framework -debug-symbols "$(IOS_ARCHIVE_DSYM_PATH)$(AEPLIFECYCLE_TARGET_NAME).framework.dSYM" \
	-framework $(TVOS_ARCHIVE_PATH)$(AEPLIFECYCLE_TARGET_NAME).framework -debug-symbols "$(TVOS_ARCHIVE_DSYM_PATH)$(AEPLIFECYCLE_TARGET_NAME).framework.dSYM" -output ./build/$(AEPLIFECYCLE_TARGET_NAME).xcframework
	xcodebuild -create-xcframework -framework $(SIMULATOR_ARCHIVE_PATH)$(AEPIDENTITY_TARGET_NAME).framework -debug-symbols "$(SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPIDENTITY_TARGET_NAME).framework.dSYM" \
	-framework $(TVOS_SIMULATOR_ARCHIVE_PATH)$(AEPIDENTITY_TARGET_NAME).framework -debug-symbols "$(TVOS_SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPIDENTITY_TARGET_NAME).framework.dSYM" \
	-framework $(IOS_ARCHIVE_PATH)$(AEPIDENTITY_TARGET_NAME).framework -debug-symbols "$(IOS_ARCHIVE_DSYM_PATH)$(AEPIDENTITY_TARGET_NAME).framework.dSYM" \
	-framework $(TVOS_ARCHIVE_PATH)$(AEPIDENTITY_TARGET_NAME).framework -debug-symbols "$(TVOS_ARCHIVE_DSYM_PATH)$(AEPIDENTITY_TARGET_NAME).framework.dSYM" -output ./build/$(AEPIDENTITY_TARGET_NAME).xcframework
	xcodebuild -create-xcframework -framework $(SIMULATOR_ARCHIVE_PATH)$(AEPSIGNAL_TARGET_NAME).framework -debug-symbols "$(SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPSIGNAL_TARGET_NAME).framework.dSYM" \
	-framework $(TVOS_SIMULATOR_ARCHIVE_PATH)$(AEPSIGNAL_TARGET_NAME).framework -debug-symbols "$(TVOS_SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPSIGNAL_TARGET_NAME).framework.dSYM" \
	-framework $(IOS_ARCHIVE_PATH)$(AEPSIGNAL_TARGET_NAME).framework -debug-symbols "$(IOS_ARCHIVE_DSYM_PATH)$(AEPSIGNAL_TARGET_NAME).framework.dSYM" \
	-framework $(TVOS_ARCHIVE_PATH)$(AEPSIGNAL_TARGET_NAME).framework -debug-symbols "$(TVOS_ARCHIVE_DSYM_PATH)$(AEPSIGNAL_TARGET_NAME).framework.dSYM" -output ./build/$(AEPSIGNAL_TARGET_NAME).xcframework
	xcodebuild -create-xcframework -framework $(SIMULATOR_ARCHIVE_PATH)$(AEPRULESENGINE_TARGET_NAME).framework -debug-symbols "$(SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPRULESENGINE_TARGET_NAME).framework.dSYM" \
	-framework $(TVOS_SIMULATOR_ARCHIVE_PATH)$(AEPRULESENGINE_TARGET_NAME).framework -debug-symbols "$(TVOS_SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPRULESENGINE_TARGET_NAME).framework.dSYM" \
	-framework $(IOS_ARCHIVE_PATH)$(AEPRULESENGINE_TARGET_NAME).framework -debug-symbols "$(IOS_ARCHIVE_DSYM_PATH)$(AEPRULESENGINE_TARGET_NAME).framework.dSYM" \
	-framework $(TVOS_ARCHIVE_PATH)$(AEPRULESENGINE_TARGET_NAME).framework -debug-symbols "$(TVOS_ARCHIVE_DSYM_PATH)$(AEPRULESENGINE_TARGET_NAME).framework.dSYM" -output ./build/$(AEPRULESENGINE_TARGET_NAME).xcframework

_archive-ios: clean build-ios
	xcodebuild -create-xcframework -framework $(SIMULATOR_ARCHIVE_PATH)$(AEPSERVICES_TARGET_NAME).framework -debug-symbols "$(SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPSERVICES_TARGET_NAME).framework.dSYM" \
	-framework $(IOS_ARCHIVE_PATH)$(AEPSERVICES_TARGET_NAME).framework -debug-symbols "$(IOS_ARCHIVE_DSYM_PATH)$(AEPSERVICES_TARGET_NAME).framework.dSYM" -output ./build/$(AEPSERVICES_TARGET_NAME).xcframework
	xcodebuild -create-xcframework -framework $(SIMULATOR_ARCHIVE_PATH)$(AEPCORE_TARGET_NAME).framework -debug-symbols "$(SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPCORE_TARGET_NAME).framework.dSYM" \
	-framework $(IOS_ARCHIVE_PATH)$(AEPCORE_TARGET_NAME).framework -debug-symbols "$(IOS_ARCHIVE_DSYM_PATH)$(AEPCORE_TARGET_NAME).framework.dSYM" -output ./build/$(AEPCORE_TARGET_NAME).xcframework
	xcodebuild -create-xcframework -framework $(SIMULATOR_ARCHIVE_PATH)$(AEPLIFECYCLE_TARGET_NAME).framework -debug-symbols "$(SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPLIFECYCLE_TARGET_NAME).framework.dSYM" \
	-framework $(IOS_ARCHIVE_PATH)$(AEPLIFECYCLE_TARGET_NAME).framework -debug-symbols "$(IOS_ARCHIVE_DSYM_PATH)$(AEPLIFECYCLE_TARGET_NAME).framework.dSYM" -output ./build/$(AEPLIFECYCLE_TARGET_NAME).xcframework
	xcodebuild -create-xcframework -framework $(SIMULATOR_ARCHIVE_PATH)$(AEPIDENTITY_TARGET_NAME).framework -debug-symbols "$(SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPIDENTITY_TARGET_NAME).framework.dSYM" \
	-framework $(IOS_ARCHIVE_PATH)$(AEPIDENTITY_TARGET_NAME).framework -debug-symbols "$(IOS_ARCHIVE_DSYM_PATH)$(AEPIDENTITY_TARGET_NAME).framework.dSYM" -output ./build/$(AEPIDENTITY_TARGET_NAME).xcframework
	xcodebuild -create-xcframework -framework $(SIMULATOR_ARCHIVE_PATH)$(AEPSIGNAL_TARGET_NAME).framework -debug-symbols "$(SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPSIGNAL_TARGET_NAME).framework.dSYM" \
	-framework $(IOS_ARCHIVE_PATH)$(AEPSIGNAL_TARGET_NAME).framework -debug-symbols "$(IOS_ARCHIVE_DSYM_PATH)$(AEPSIGNAL_TARGET_NAME).framework.dSYM" -output ./build/$(AEPSIGNAL_TARGET_NAME).xcframework
	xcodebuild -create-xcframework -framework $(SIMULATOR_ARCHIVE_PATH)$(AEPRULESENGINE_TARGET_NAME).framework -debug-symbols "$(SIMULATOR_ARCHIVE_DSYM_PATH)$(AEPRULESENGINE_TARGET_NAME).framework.dSYM" \
	-framework $(IOS_ARCHIVE_PATH)$(AEPRULESENGINE_TARGET_NAME).framework -debug-symbols "$(IOS_ARCHIVE_DSYM_PATH)$(AEPRULESENGINE_TARGET_NAME).framework.dSYM" -output ./build/$(AEPRULESENGINE_TARGET_NAME).xcframework

build-ios:
	xcodebuild archive -project AEPCore.xcodeproj -scheme AEP-All -archivePath "./build/ios.xcarchive" -sdk iphoneos -destination="iOS" SKIP_INSTALL=NO BUILD_LIBRARY_FOR_DISTRIBUTION=YES AEP_RULES_ENGINE_VERSION=$(RULES_ENGINE_VERSION)
	xcodebuild archive -project AEPCore.xcodeproj -scheme AEP-All -archivePath "./build/ios_simulator.xcarchive" -sdk iphonesimulator -destination="iOS Simulator" SKIP_INSTALL=NO BUILD_LIBRARY_FOR_DISTRIBUTION=YES AEP_RULES_ENGINE_VERSION=$(RULES_ENGINE_VERSION)

build-tvos:
	xcodebuild archive -project AEPCore.xcodeproj -scheme AEP-All -archivePath "./build/tvos.xcarchive" -sdk appletvos -destination="tvOS" SKIP_INSTALL=NO BUILD_LIBRARY_FOR_DISTRIBUTION=YES AEP_RULES_ENGINE_VERSION=$(RULES_ENGINE_VERSION)
	xcodebuild archive -project AEPCore.xcodeproj -scheme AEP-All -archivePath "./build/tvos_simulator.xcarchive" -sdk appletvsimulator -destination="tvOS Simulator" SKIP_INSTALL=NO BUILD_LIBRARY_FOR_DISTRIBUTION=YES AEP_RULES_ENGINE_VERSION=$(RULES_ENGINE_VERSION)

zip:
	cd build && zip -r -X $(AEPCORE_TARGET_NAME).xcframework.zip $(AEPCORE_TARGET_NAME).xcframework/
	cd build && zip -r -X $(AEPSERVICES_TARGET_NAME).xcframework.zip $(AEPSERVICES_TARGET_NAME).xcframework/
	cd build && zip -r -X $(AEPLIFECYCLE_TARGET_NAME).xcframework.zip $(AEPLIFECYCLE_TARGET_NAME).xcframework/
	cd build && zip -r -X $(AEPIDENTITY_TARGET_NAME).xcframework.zip $(AEPIDENTITY_TARGET_NAME).xcframework/
	cd build && zip -r -X $(AEPSIGNAL_TARGET_NAME).xcframework.zip $(AEPSIGNAL_TARGET_NAME).xcframework/
	cd build && zip -r -X $(AEPRULESENGINE_TARGET_NAME).xcframework.zip $(AEPRULESENGINE_TARGET_NAME).xcframework/
	swift package compute-checksum build/$(AEPCORE_TARGET_NAME).xcframework.zip
	swift package compute-checksum build/$(AEPSERVICES_TARGET_NAME).xcframework.zip
	swift package compute-checksum build/$(AEPLIFECYCLE_TARGET_NAME).xcframework.zip
	swift package compute-checksum build/$(AEPIDENTITY_TARGET_NAME).xcframework.zip
	swift package compute-checksum build/$(AEPSIGNAL_TARGET_NAME).xcframework.zip
	swift package compute-checksum build/$(AEPRULESENGINE_TARGET_NAME).xcframework.zip
# Targets - CI steps

clean:
	rm -rf ./build

format: lint-autocorrect swift-format

swift-format:
	swiftformat . --swiftversion 5.10

lint-autocorrect:	
	swiftlint --fix

lint:
	swiftlint lint

checkFormat:
	swiftformat . --lint --swiftversion 5.10

loc:
	# use the following brew command to install cloc
	# brew install cloc
	cloc AEPSignal/Sources AEPIdentity/Sources AEPLifecycle/Sources AEPCore/Sources AEPServices/Sources	

version-source-code:
	(echo "AEPCore - ${BLUE}$(shell cat ./AEPCore/Sources/configuration/ConfigurationConstants.swift | egrep '\s*EXTENSION_VERSION\s*=\s*\"(.*)\"' | ruby -e "puts gets.scan(/\"(.*)\"/)[0] " | tr -d '"')${NC}")
	(echo "AEPIdentity - ${BLUE}$(shell cat ./AEPIdentity/Sources/IdentityConstants.swift | egrep '\s*EXTENSION_VERSION\s*=\s*\"(.*)\"' | ruby -e "puts gets.scan(/\"(.*)\"/)[0] " | tr -d '"')${NC}")
	(echo "AEPLifecycle - ${BLUE}$(shell cat ./AEPLifecycle/Sources/LifecycleConstants.swift | egrep '\s*EXTENSION_VERSION\s*=\s*\"(.*)\"' | ruby -e "puts gets.scan(/\"(.*)\"/)[0] " | tr -d '"')${NC}")
	(echo "AEPSignal - ${BLUE}$(shell cat ./AEPSignal/Sources/SignalConstants.swift | egrep '\s*EXTENSION_VERSION\s*=\s*\"(.*)\"' | ruby -e "puts gets.scan(/\"(.*)\"/)[0] " | tr -d '"')${NC}")

test-SPM-integration:
	(sh ./Script/test-SPM.sh)

# CocoaPods distribution was removed. Kept as a no-op because the shared release workflow
# (adobe/aepsdk-commons ios-release.yml) still calls it before building the XCFrameworks.
test-podspec:
	@echo "CocoaPods is no longer supported; skipping podspec verification."

api-check:
	(sh ./Script/api-check.sh  --check --platform ios)
	(sh ./Script/api-check.sh  --check --platform tvos)

api-dump:
	(sh ./Script/api-check.sh  --dump --platform ios)
	(sh ./Script/api-check.sh  --dump --platform tvos)