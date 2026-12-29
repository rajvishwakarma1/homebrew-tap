cask "dollop" do
  version "1.3.1"
  sha256 "619893c7047041596509680c26f140c925297a2900ce989e3f92a3b57b53fbae"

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
