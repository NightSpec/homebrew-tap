cask "fanpilot" do
  version "0.6.8"
  sha256 "4b3a6ac7bd2cd33bdb628e0bc275fc6de7810ed4c82dc216dd145467d2e072ac"

  url "https://github.com/NightSpec/fanpilot-app/releases/download/v#{version}/FanPilot-#{version}.dmg"
  name "FanPilot"
  desc "Menu bar fan control for Macs, with safety limits"
  homepage "https://github.com/NightSpec/fanpilot-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "fanpilot@beta"
  depends_on macos: ">= :ventura"
  # FanPilot updates itself (Sparkle, signed updates); `brew upgrade` leaves it alone.
  auto_updates true

  app "FanPilot.app"

  # The helper lives inside the app; when the app is removed it hands the fans back to macOS and stops.
  uninstall quit: "com.fanpilot.app"

  zap trash: [
    "/Library/Application Support/FanPilot",
    "~/Library/Caches/com.fanpilot.app",
    "~/Library/HTTPStorages/com.fanpilot.app",
    "~/Library/Preferences/com.fanpilot.app.plist",
  ]

  caveats <<~EOS
    First launch (FanPilot is not notarized by Apple yet):
      1. Open FanPilot. If macOS says it can't verify it, click Done, then open
         System Settings > Privacy & Security and click "Open Anyway":
           open "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension"
      2. In the FanPilot panel press "Turn on" and allow FanPilot under
         Login Items > Allow in the Background. FanPilot shows a guide for this.
    Before uninstalling, switch off Fan control at the bottom of the panel.

    Primera vez: abre FanPilot; si macOS no la deja abrir, ve a Ajustes del Sistema >
    Privacidad y seguridad y pulsa "Abrir igualmente" (comando de arriba). Después pulsa
    "Activar" en el panel y sigue la guía. Antes de desinstalar, apaga "Control de ventiladores".
  EOS
end
