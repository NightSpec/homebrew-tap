cask "fanpilot" do
  version "0.4.0"
  sha256 "0eb95fceb0364335514dfbf2c8461abc18e7d0c8f4a4272d46a6bd0f93301d95"

  url "https://github.com/NightSpec/fanpilot-app/releases/download/v#{version}/FanPilot-#{version}.dmg"
  name "FanPilot"
  desc "Menu bar fan control for Apple Silicon Macs, with safety limits"
  homepage "https://github.com/NightSpec/fanpilot-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "FanPilot.app"

  # The helper lives inside the app; when the app is removed it hands the fans back to macOS and stops.
  uninstall quit: "com.fanpilot.app"

  zap trash: [
    "/Library/Application Support/FanPilot",
    "~/Library/Preferences/com.fanpilot.app.plist",
  ]

  caveats <<~EOS
    Open FanPilot and press "Turn on" once: macOS asks you to allow its helper
    in System Settings > General > Login Items.
    Before uninstalling, switch off Fan control at the bottom of the panel.
  EOS
end
