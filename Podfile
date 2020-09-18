# Uncomment the next line to define a global platform for your project
 platform :ios, '9.0'

target 'OTS2' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  pod 'SVProgressHUD', '~> 2.2'
  pod 'FirebaseInstanceID'
  pod 'Eureka'
  pod 'Firebase'
  pod 'Firebase/Auth'
  pod 'Firebase/Crash'
  pod 'Crashlytics'
  pod 'SwifterSwift', '~> 5.2'
  pod 'SwiftMessages'
  pod 'TextAttributes', '~> 2.0'
  pod 'EAIntroView', '~> 2.12'
  pod 'EARestrictedScrollView'
  pod 'Fabric', '~> 1.10'
  # Pods for OTS2
post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '9.2'
    end
  end
end
end
