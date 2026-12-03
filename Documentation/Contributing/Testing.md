# Running tests and using AEPTestUtils

## Where the test code lives

| Code | Location | Shipped? |
| --- | --- | --- |
| SDK sources (`AEPCore`, `AEPServices`, `AEPIdentity`, `AEPLifecycle`, `AEPSignal`) | `AEP*/Sources` | Yes (`Package.swift`) |
| Shared test utilities (`AEPTestUtils`: `TestableExtensionRuntime`, `MockNetworkService`, `TestBase`, `AnyCodableAsserts`, ...) | [aepsdk-testutils-ios](https://github.com/adobe/aepsdk-testutils-ios) | No. It is a separate, test-only SPM package. |
| Core-private fixtures (`AEPCoreMocks`, `AEPServicesMocks`) | `AEPCore/Mocks`, `AEPServices/Mocks` | No |
| Tests | `AEP*/Tests`, `AEPIntegrationTests` | No |

`AEPTestUtils` depends on `AEPCore`. Core must therefore **never** depend on `AEPTestUtils` in `Package.swift`, because that would create a dependency cycle and ship test code to every consumer. Instead, core's tests run from a dedicated test project that references both packages:

```
TestApps/AEPCoreSPMTests/AEPCoreSPMTests.xcodeproj
├── local package: ../..                          (this repository: AEPCore, AEPServices, ...)
├── remote package: aepsdk-testutils-ios          (AEPTestUtils, branch ios27-spm until released)
├── remote package: aepsdk-rulesengine-ios        (for @testable import AEPRulesEngine)
├── static libraries: AEPCoreMocks, AEPServicesMocks (core-private fixtures)
└── unit test bundles: AEPCoreTests, AEPServicesTests, AEPIdentityTests,
                       AEPLifecycleTests, AEPSignalTests, AEPIntegrationTests
```

`AEPTestUtils` itself depends on `aepsdk-core-ios` by URL. The local package `../..` overrides that remote Core (Xcode's local package override), so the project resolves a single copy of `AEPCore`. This works only when the checkout folder is named `aepsdk-core-ios`, because SwiftPM derives a local package's identity from its folder name; CI checks out into `~/aepsdk-core-ios` for this reason. SwiftPM reports a "Conflicting identity" warning for this override, which is expected. No sibling checkout is needed.

## Running tests

```bash
make test-all                 # all test bundles, iOS
make test-all-tvos            # all test bundles, tvOS
make aep-core-unit-test       # one bundle (also: aep-services/-identity/-lifecycle/-signal-unit-test, integration-test, *-tvos-*)
make check-test-setup         # guard: no test code/dependencies in the shipped package; test project membership is complete
```

You can also open `TestApps/AEPCoreSPMTests/AEPCoreSPMTests.xcodeproj` in Xcode and use the `AEPCoreSPMTests-All` scheme, or a per-bundle scheme. Tests use the `Debug` configuration only, because `@testable import` requires testability, which SPM enables only in Debug.

> [!WARNING]
> If the repositories live in a privacy-protected folder (`~/Documents`, `~/Desktop`, `~/Downloads`), the simulator may fail to load the test bundles with *"Failed to create a bundle instance"*. Keep DerivedData outside those folders, for example: `make test-all TEST_DERIVED_DATA=~/Library/Developer/Xcode/DerivedData/AEPCoreSPMTests`.

## Adding test code

* **New test file:** add it to the matching test target in `AEPCoreSPMTests.xcodeproj`. `make check-test-setup` fails if any `.swift` file under `AEP*/Tests`, `AEP*/Mocks` or `AEPIntegrationTests` is not part of the test project.
* **Fixture used only by core's tests:** place it in `AEPServices/Mocks` (dependencies on `AEPServices` only) or `AEPCore/Mocks`, and add it to the `AEPServicesMocks` and/or `AEPCoreMocks` target.
* **Utility useful to other extensions:** contribute it to [aepsdk-testutils-ios](https://github.com/adobe/aepsdk-testutils-ios) and import it with `import AEPTestUtils` (or `@testable import AEPTestUtils`).

## Sample apps

The sample apps (`TestApp_Swift`, `TestApp_Objc`, their tvOS variants, `TestAppExtension`, `E2E_Swift`, `PerformanceApp`) live in `TestApps/AEPCoreTestApp.xcodeproj`. They consume this repository through Swift Package Manager (local package `..`), not CocoaPods.

* Open `TestApps/AEPCoreTestApp.xcodeproj` on its own. Don't add it to a workspace with `AEPCore.xcodeproj`, because its framework targets would produce a second `AEPCore` module.
* Build all apps from the command line with `make build-sample-apps`.

## Release XCFrameworks (no CocoaPods)

The repository doesn't use CocoaPods. `AEPCore.xcodeproj` contains only the framework targets used to build the release XCFrameworks (`make archive`), including an `AEPRulesEngine` framework target. That target compiles the [aepsdk-rulesengine-ios](https://github.com/adobe/aepsdk-rulesengine-ios) sources that `make setup-deps` clones into `.deps/` (gitignored), at the minimum version declared in `Package.swift`. This keeps `AEPRulesEngine.xcframework` a separate, dynamically linked framework, as in previous releases. Linking the SPM product instead would statically embed the rules engine into `AEPCore.framework`.

Run `make setup-deps` before opening `AEPCore.xcodeproj` in Xcode. `make lint` uses `swiftlint` from your `PATH` (`brew install swiftlint`).

## Making core changes that affect AEPTestUtils

1. Make the core change and the matching `aepsdk-testutils-ios` change on branches in both repositories.
2. Point core's test project at the `aepsdk-testutils-ios` branch: drag your local `aepsdk-testutils-ios` checkout into the open `AEPCoreSPMTests` project (do not commit that), or push the branch and temporarily change the package requirement.
3. Release core first, then release `aepsdk-testutils-ios`, raising its minimum `aepsdk-core-ios` version if needed.
