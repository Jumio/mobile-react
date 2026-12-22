require "json"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

Pod::Spec.new do |s|
  s.name         = package["name"]
  s.version      = package["version"]
  s.summary      = package["description"]
  s.description  = <<-DESC
                  react-native-jumio-mobilesdk
                   DESC
  s.homepage     = "https://github.com/Jumio/mobile-react"
  s.license      = package["license"]
  s.authors      = { "Jumio Corporation" => "support@jumio.com" }
  s.platforms    = { :ios => "15.0" }
  s.source       = { :git => "https://github.com/Jumio/mobile-react.git", :tag => "#{s.version}" }

  s.source_files = "ios/**/*.{h,c,m,swift}"
  s.requires_arc = true

  s.pod_target_xcconfig = {
      'OTHER_SWIFT_FLAGS' => '-no-verify-emitted-module-interface',
  }

  # The SDK loads Default UI, Liveness and NFC dynamically at runtime, so nothing autolinks them.
  # Link them into the app explicitly, otherwise they are embedded but never loaded
  # (e.g. defaultUINotAvailable).
  s.user_target_xcconfig = {
      'OTHER_LDFLAGS' => '$(inherited) -framework JumioDefaultUI -framework JumioLiveness -framework JumioNFC',
  }

  s.dependency "React-Core"

  spm_dependency(s,
    url: "https://github.com/Jumio/mobile-sdk-ios.git",
    requirement: { kind: "upToNextMinorVersion", minimumVersion: "4.20.0" },
    products: ["Jumio", "JumioDefaultUI", "JumioLiveness", "JumioNFC", "JumioLocalization"],
    # JumioLivenessClient is a transitive binary target of JumioLiveness (not a product), but it must be embedded too
    embed_frameworks: ["Jumio", "JumioDefaultUI", "JumioLiveness", "JumioLivenessClient", "JumioNFC"]
  )
end
