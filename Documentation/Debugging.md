# Implementation Validation with Assurance

The AEP SDK offers an extension to quickly inspect, validate, debug data collection, and experiences for any mobile app using the AEP SDK. We built Assurance to do the heavy lifting of getting an SDK implementation right, so app developers can focus on creating engaging experiences.

## Quick Setup

#### Add Assurance to your app

Add the Assurance extension with Swift Package Manager. In Xcode, select **File > Add Package Dependencies...**, enter `https://github.com/adobe/aepsdk-assurance-ios.git`, and add the `AEPAssurance` product to your app target.

Or, in a `Package.swift`:

```swift
.package(url: "https://github.com/adobe/aepsdk-assurance-ios.git", .upToNextMajor(from: "5.0.0"))
```

#### Update Extension Registration

Register Assurance extension by including `Assurance.self` in the list of extensions registered with `MobileCore.registerExtensions`.

```diff
+ import AEPAssurance

func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {

+  MobileCore.registerExtensions([Assurance.self, Lifecycle.self, Identity.self, Signal.self, ...], {
+     //...
+  })
-  MobileCore.registerExtensions([Lifecycle.self, Identity.self, Signal.self, ...], {
-      //...
-  })

  return true
} 
```

#### Next steps

Now that Assurance is installed and registered with Core, there are just a few more steps required.

- Assurance implementation instructions can be found [here](https://aep-sdks.gitbook.io/docs/beta/project-griffon/set-up-project-griffon#implement-project-griffon-session-start-apis-ios).
- Steps on how to use Assurance to validate SDK implementation can be found [here](https://aep-sdks.gitbook.io/docs/beta/project-griffon/using-project-griffon).
