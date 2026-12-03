#!/bin/bash

# Builds a small Swift 6 package that uses this checkout of AEPCore and calls the public
# completion handler APIs with plain closures from @MainActor code.
# The completions are @preconcurrency @Sendable, so this must compile (warnings are fine).
# If a completion lost @Sendable, Swift 6 would infer main actor isolation and the app
# would crash at runtime when the SDK calls it on its own queue.

set -e

PROJECT_NAME=Swift6Consumer
DERIVED_DATA_PATH="${DERIVED_DATA_PATH:-build/swift6-consumer}"

rm -rf $PROJECT_NAME
mkdir -p $PROJECT_NAME/Sources/$PROJECT_NAME
cd $PROJECT_NAME

cat > Package.swift <<MANIFEST
// swift-tools-version:6.0
import PackageDescription
let package = Package(
    name: "$PROJECT_NAME",
    platforms: [.iOS(.v15), .tvOS(.v15)],
    products: [.library(name: "$PROJECT_NAME", targets: ["$PROJECT_NAME"])],
    dependencies: [
        .package(name: "aepsdk-core-ios", path: "../")
    ],
    targets: [
        .target(
            name: "$PROJECT_NAME",
            dependencies: [
                .product(name: "AEPCore", package: "aepsdk-core-ios"),
                .product(name: "AEPIdentity", package: "aepsdk-core-ios"),
                .product(name: "AEPLifecycle", package: "aepsdk-core-ios"),
                .product(name: "AEPServices", package: "aepsdk-core-ios"),
                .product(name: "AEPSignal", package: "aepsdk-core-ios")
            ],
            swiftSettings: [.swiftLanguageMode(.v6)])
    ]
)
MANIFEST

cat > Sources/$PROJECT_NAME/Swift6Consumer.swift <<'SOURCE'
import AEPCore
import AEPIdentity
import AEPLifecycle
import AEPSignal
import Foundation

@MainActor
final class Swift6Consumer {
    var status = ""

    func start() {
        MobileCore.registerExtensions([Identity.self, Lifecycle.self, Signal.self]) {
            MobileCore.configureWith(appId: "appId")
        }
        MobileCore.getPrivacyStatus { privacyStatus in
            let value = "\(privacyStatus.rawValue)"
            Task { @MainActor in self.status = value }
        }
        MobileCore.getSdkIdentities { identities, _ in
            let value = identities ?? ""
            Task { @MainActor in self.status = value }
        }
        Identity.getExperienceCloudId { ecid, _ in
            let value = ecid ?? ""
            Task { @MainActor in self.status = value }
        }
        let event = Event(name: "Swift6Consumer", type: EventType.custom, source: EventSource.requestContent, data: nil)
        MobileCore.dispatch(event: event) { _ in }
    }
}
SOURCE

for platform in "iOS Simulator" "tvOS Simulator"; do
    echo "############# Swift 6 consumer: $platform ###############"
    xcodebuild build -scheme $PROJECT_NAME -destination "generic/platform=$platform" -derivedDataPath "$DERIVED_DATA_PATH"
done

cd ..
rm -rf $PROJECT_NAME
