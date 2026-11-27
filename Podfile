# Uncomment the next line to define a global platform for your project
platform :ios, '15.0'

# Comment the next line if you don't want to use dynamic frameworks
use_frameworks!

workspace 'AEPCore'

pod 'SwiftLint', '0.52.0'

def core_main
  project 'AEPCore.xcodeproj'
  pod 'AEPRulesEngine', :git => 'https://github.com/adobe/aepsdk-rulesengine-ios.git', :branch => 'main'
end

def core_staging
  project 'AEPCore.xcodeproj'
  pod 'AEPRulesEngine', :git => 'https://github.com/adobe/aepsdk-rulesengine-ios.git', :branch => 'staging'
end

def core_dev
  project 'AEPCore.xcodeproj'
  pod 'AEPRulesEngine', :git => 'https://github.com/adobe/aepsdk-rulesengine-ios.git', :branch => 'dev-v5.0.0'
end

target 'AEPCore' do
  core_main
end

target 'AEPSignal' do
  core_main
end

target 'AEPIdentity' do
  core_main
end

target 'AEPLifecycle' do
  core_main
end

# Sample apps (TestApps/AEPCoreTestApp.xcodeproj) use Swift Package Manager; see Documentation/Contributing/Testing.md#sample-apps

post_install do |pi|
  pi.pods_project.targets.each do |t|
    t.build_configurations.each do |bc|
      bc.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'
      bc.build_settings['TVOS_DEPLOYMENT_TARGET'] = '15.0'
      bc.build_settings['SUPPORTED_PLATFORMS'] = 'iphoneos iphonesimulator appletvos appletvsimulator'
      bc.build_settings['TARGETED_DEVICE_FAMILY'] = "1,2,3"
    end
  end
end
