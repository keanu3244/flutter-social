Pod::Spec.new do |s|
  s.name             = 'app_icon_provider'
  s.version          = '0.0.1'
  s.summary          = 'Local plugin to fetch app icon bytes.'
  s.description      = <<-DESC
                       Local plugin to fetch app icon bytes for About Us page.
                       DESC
  s.homepage         = 'https://inke.com'
  s.license          = { :type => 'MIT', :file => '../LICENSE' }
  s.author           = { 'inke' => 'dev@inke.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'Classes/**/*'
  s.dependency 'Flutter'
  s.platform     = :ios, '11.0'
  s.swift_version = '5.0'
end
