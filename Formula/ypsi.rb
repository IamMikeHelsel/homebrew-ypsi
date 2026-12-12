class Ypsi < Formula
  desc "Mac display controls, saved setups and temporary HiDPI desktops"
  homepage "https://github.com/IamMikeHelsel/Ypsi-Display"
  url "https://github.com/IamMikeHelsel/Ypsi-Display/archive/refs/tags/source-1.1.0-preview.2.tar.gz"
  version "1.1.0-preview.2"
  sha256 "3767b358c299de47ba2a24ded1dbcb4c4f8aa48bc51b9f0ac9a125ad3f0b3dec"
  license "MIT"

  depends_on xcode: ["26.0", :build]
  depends_on macos: :tahoe

  def install
    # Load Apple's SwiftUI macros in process. Homebrew already sandboxes this build.
    platform = Utils.safe_popen_read("xcrun", "--sdk", "macosx", "--show-sdk-platform-path").strip
    macros = Pathname(platform)/"Developer/usr/lib/swift/host/plugins/libSwiftUIMacros.dylib"
    flags = []
    flags << %Q(OTHER_SWIFT_FLAGS=$(inherited) -load-plugin-library "#{macros}") if macros.exist?

    system "xcodebuild", "-project", "Ypsi/Ypsi.xcodeproj", "-scheme", "Ypsi",
                         "-configuration", "Release", "-destination", "platform=macOS",
                         "-derivedDataPath", buildpath/"build",
                         "CODE_SIGN_STYLE=Manual", "CODE_SIGN_IDENTITY=-", "DEVELOPMENT_TEAM=",
                         "OTHER_CODE_SIGN_FLAGS=", "PRODUCT_BUNDLE_IDENTIFIER=dev.lab44.ypsi.Local",
                         *flags,
                         "ONLY_ACTIVE_ARCH=YES", "build"

    libexec.install "build/Build/Products/Release/Ypsi.app"
    (bin/"ypsi").write <<~SH
      #!/bin/sh
      exec /usr/bin/open "#{opt_libexec}/Ypsi.app"
    SH
  end

  def caveats
    <<~EOS
      Run ypsi to open the menu-bar app. Quit Ypsi before upgrading or uninstalling.
      This developer preview is built locally with Xcode and signed ad hoc.
      It is not notarized. The app stays in #{opt_libexec}.
      It uses separate preferences from the official Developer ID build.
      Hardware settings can persist and may damage equipment outside OEM limits.
      Read the EULA in Settings or at
      https://github.com/IamMikeHelsel/Ypsi-Display/blob/source-1.1.0-preview.2/EULA.txt
    EOS
  end

  test do
    app = libexec/"Ypsi.app"
    assert_path_exists app/"Contents/MacOS/Ypsi"
    assert_path_exists app/"Contents/Resources/PrivacyInfo.xcprivacy"
    assert_match "HARDWARE RISK NOTICE", (app/"Contents/Resources/EULA.txt").read
    assert_match "Permission is hereby granted", (app/"Contents/Resources/LICENSE").read
    system "/bin/sh", "-n", bin/"ypsi"
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", app
    assert_equal "dev.lab44.ypsi.Local",
                 shell_output("/usr/bin/plutil -extract CFBundleIdentifier raw '#{app}/Contents/Info.plist'").strip
  end
end
