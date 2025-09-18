#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint socket_connection_plugin.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'socket_connection_plugin'
  s.version          = '0.0.1'
  s.summary          = 'Flutter bridge for SocketConnection iOS SDK.'
  s.description      = <<-DESC
Flutter 插件封装了 SocketConnection 长连接能力。
  DESC
  s.homepage         = 'http://example.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Your Company' => 'email@example.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'Classes/**/*'
  s.dependency 'Flutter'
  s.dependency 'CocoaAsyncSocket', '~> 7.6'
  s.dependency 'SwiftProtobuf', '~> 1.6'
  s.dependency 'YYModel', '~> 1.0'
  s.dependency 'MIHCrypto', '~> 0.4'
  s.platform         = :ios, '13.0'

  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386'
  }
  s.swift_version = '5.7'

  # 若插件使用隐私相关 API，可在此声明资源文件。
  # s.resource_bundles = {
  #   'socket_connection_plugin_privacy' => ['Resources/PrivacyInfo.xcprivacy']
  # }
end
