cask "dollop" do
  version "1.2"
  sha256 "bf5e813323a15acace8b333b30074a683446f2054ab21813702f54e778be8c89"

  url "https://github.com/rajvishwakarma1/dollop/releases/download/v#{version}/Dollop.dmg"
  name "Dollop"
  desc "Music and a file shelf in the notch"
  homepage "https://dollop.rajvishwakarma.in/"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Dollop.app"

  # Dollop is not notarised by Apple, so macOS would refuse to open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Dollop.app"]
  end

  uninstall quit: "local.dollop"

  zap trash: [
    "~/Library/Application Support/Dollop",
    "~/Library/Preferences/local.dollop.plist",
  ]
end
