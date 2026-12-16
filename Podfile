#source 'https://github.com/CocoaPods/Specs.git'

platform :ios, '13.0'

target 'MHGAdSDKDemo' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for MHAdSDKDemo
  
  # ----- -----
  # MHSDK
  pod 'MHGAdSDK', '~> 1.1.0'
  pod 'Google-Mobile-Ads-SDK', '~> 13.9.0'
  pod 'GoogleMobileAdsMediationPangle'
  pod 'GoogleMobileAdsMediationFacebook'
  pod 'GoogleMobileAdsMediationInMobi'
  pod 'AdSurgeADN', '~> 2.0.1'
  
end


# IPHONEOS_DEPLOYMENT_TARGET
post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      current = config.build_settings['IPHONEOS_DEPLOYMENT_TARGET']

      if current.nil? || Gem::Version.new(current) < Gem::Version.new('15.0')
        config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'
      end
    end
  end
end
