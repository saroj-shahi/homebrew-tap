cask "bezel-critter" do
  version "1.1.0"
  sha256 "42fb23909d4a7452ae862cfae44f8252a939649d483c9900b533229d426113dc"

  url "https://github.com/saroj-shahi/bezel-critter/releases/download/v#{version}/BezelCritter-#{version}.zip"
  name "Bezel Critter"
  desc "Tiny realistic creatures living inside your MacBook notch"
  homepage "https://github.com/saroj-shahi/bezel-critter"

  depends_on macos: ">= :ventura"

  app "BezelCritter.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/BezelCritter.app"]
  end

  uninstall quit: [
    "com.sarojshahi.bezelcritter",
    "com.bezelcritter.app",
  ]

  zap trash: [
    "~/Library/Preferences/com.sarojshahi.bezelcritter.plist",
    "~/Library/Preferences/com.bezelcritter.app.plist",
  ]
end
