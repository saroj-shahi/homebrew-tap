cask "bezel-critter" do
  version "1.2.0"
  sha256 "72d0e36ac75e91ed3d1f4edf8637a0f9a66062604224d845abc6f8f3a474e88d"

  url "https://github.com/saroj-shahi/bezel-critter/releases/download/v#{version}/BezelCritter-#{version}.zip"
  name "Bezel Critter"
  desc "Tiny realistic creatures living inside your MacBook notch"
  homepage "https://github.com/saroj-shahi/bezel-critter"

  depends_on macos: :ventura

  app "BezelCritter.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/BezelCritter.app"]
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
