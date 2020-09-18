# Uncomment the next line to define a global platform for your project
 platform :ios, '10.0'

target 'OTS2' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  pod 'Firebase/Analytics'
  pod 'SVProgressHUD'
  pod 'FirebaseInstanceID'
  pod 'Eureka'
  pod 'Firebase/Firestore'
  pod 'Firebase/Auth'
  pod 'Crashlytics'
  pod 'SwifterSwift'
  pod 'SwiftMessages'
  pod 'TextAttributes'
  pod 'EAIntroView'
  pod 'EARestrictedScrollView'
  pod 'Fabric'
  # Pods for OTS2
post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '9.2'
    end
  end
end
end
