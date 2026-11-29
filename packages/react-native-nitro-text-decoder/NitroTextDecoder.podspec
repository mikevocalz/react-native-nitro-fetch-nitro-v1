require "json"
require_relative "nitro_v1_cocoapods"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

# iOS builds through Package.swift under SwiftPM and through this pod under
# CocoaPods. nitro_v1_cocoapods.rb mirrors the Package.swift targets.
Pod::Spec.new do |s|
  s.name         = "NitroTextDecoder"
  s.version      = package["version"]
  s.summary      = package["description"]
  s.homepage     = package["homepage"]
  s.license      = package["license"]
  s.authors      = package["author"]
  s.source       = { :git => "https://github.com/margelo/react-native-nitro-fetch.git", :tag => "#{s.version}" }

  s.ios.deployment_target = "16.0"
  s.osx.deployment_target = "13.0"
  s.tvos.deployment_target = "16.0"
  s.visionos.deployment_target = "1.0"

  # simdutf is tuned for -O3; ThinLTO lets the JSI binding inline into
  # the simdutf entry points. CocoaPods inherits Xcode's -Os Release
  # default otherwise, which leaves perf on the table.
  s.pod_target_xcconfig = {
    "GCC_OPTIMIZATION_LEVEL" => "3",
    "LLVM_LTO" => "YES_THIN",
  }

  # Drop simdutf's base64 support; the decoder only uses UTF transcoding.
  NitroV1CocoaPods.configure(s, package_dir: __dir__, module_name: "NitroTextDecoder",
                             defines: ["SIMDUTF_FEATURE_BASE64=0"])
end
