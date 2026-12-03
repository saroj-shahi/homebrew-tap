cask "bezel-critter" do
  version "1.1.1"
  sha256 "82f33403e4dfdb5caf1d26797668c4038a20297d2df44bf3b2696dac991f35a9"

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
