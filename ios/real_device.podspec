Pod::Spec.new do |s|
  s.name             = 'real_device'
  s.version          = '0.1.0'
  s.summary          = 'Comprehensive device security checks for Flutter apps.'
  s.description      = <<-DESC
Comprehensive device security checks for Flutter apps — root/jailbreak,
emulator, hooking frameworks, VPN, biometrics, and more.
                       DESC
  s.homepage         = 'https://github.com/ArkFlutterPlaza/real_device'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'FlutterPlaza' => 'info@flutterplaza.com' }
  s.source           = { :path => '.' }
  s.source_files = 'Sources/real_device/**/*.swift'
  s.dependency 'Flutter'
  s.platform = :ios, '12.0'

  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386'
  }
  s.swift_version = '5.9'
  s.module_name = 'real_device'

  s.resource_bundles = {'real_device_privacy' => ['Sources/real_device/PrivacyInfo.xcprivacy']}
end
