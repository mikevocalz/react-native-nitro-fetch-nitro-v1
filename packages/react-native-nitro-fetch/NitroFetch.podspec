require "json"
require_relative "nitro_v1_cocoapods"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

# iOS builds through Package.swift under SwiftPM and through this pod under
# CocoaPods. nitro_v1_cocoapods.rb mirrors the Package.swift targets.
#
# Package.swift keeps the Objective-C++ sources (apple-objc/) in their own
# NitroFetchObjC target, which the Swift code imports. Here they compile in
# this pod, and apple-objc/include gets a NitroFetchObjC module map so the
# same `import NitroFetchObjC` resolves.
#
# Environment switches, as in Package.swift:
# - NITROFETCH_TRACING=1 adds the NITROFETCH_TRACING Swift condition.
# - NITROFETCH_DISABLE_DEVTOOLS_REPORTING=1 defines it for the Objective-C++.
Pod::Spec.new do |s|
  s.name         = "NitroFetch"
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

  NitroV1CocoaPods.configure(
    s,
    package_dir: __dir__,
    module_name: "NitroFetch",
    cxx_sources: ["apple-objc"],
    c_modules: { "NitroFetchObjC" => "apple-objc/include" },
    swift_flags: ENV["NITROFETCH_TRACING"] == "1" ? ["-DNITROFETCH_TRACING"] : [],
    defines: ENV["NITROFETCH_DISABLE_DEVTOOLS_REPORTING"] == "1" ? ["NITROFETCH_DISABLE_DEVTOOLS_REPORTING=1"] : []
  )

  # Swift host apps import the Objective-C facade of the Swift
  # NitroAutoPrefetcher class from a bridging header,
  # `#import <NitroFetch/NitroAutoPrefetcher.h>`, so they do not have to
  # import the Swift module and its C++ interop surface. It is the pod's only
  # public header.
  s.source_files = Array(s.attributes_hash["source_files"]) + ["apple-objc/NitroAutoPrefetcher.h"]
  s.public_header_files = "apple-objc/NitroAutoPrefetcher.h"
end
