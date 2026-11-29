require "json"
require_relative "nitro_v1_cocoapods"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

# Nitro V1 builds Apple targets through Package.swift under SwiftPM. CocoaPods
# apps build the same sources through this pod; nitro_v1_cocoapods.rb mirrors
# nitrogen's addNitrogenTargets() targets in one pod.
#
# iOS uses Network.framework (ios/NWWebSocketConnection.mm), so the vendored
# libwebsockets and mbedTLS are Android-only and not part of this pod.
Pod::Spec.new do |s|
  s.name         = "NitroFetchWebsockets"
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

  s.pod_target_xcconfig = { "OTHER_LDFLAGS" => "-lc++" }

  NitroV1CocoaPods.configure(
    s,
    package_dir: __dir__,
    module_name: "NitroFetchWebsockets",
    swift_sources: ["ios"],
    cxx_sources: ["cpp", "ios", "prewarm"],
    cxx_flags: ENV["NITRO_WS_TRACING"] == "1" ? ["-DNITRO_WS_TRACING=1"] : []
  )
end
