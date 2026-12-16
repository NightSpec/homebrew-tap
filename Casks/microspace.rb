cask "microspace" do
  version "0.2.0"
  sha256 "4ef9924fdc26e1a6e117ea597c1612b98993e0c6f27d627ef600feaa4c5a4206"

  url "https://github.com/NightSpec/microspace-app/releases/download/v#{version}/Microspace-#{version}.dmg"
  name "Microspace"
  desc "See what fills your Mac's disk and free space safely"
  homepage "https://github.com/NightSpec/microspace-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura
  # Microspace updates itself (Sparkle, signed updates); `brew upgrade` leaves it alone.
  auto_updates true

  app "Microspace.app"

  uninstall quit: "com.microspace.app"

  zap trash: [
    "~/Library/Application Support/Microspace",
    "~/Library/Caches/com.microspace.app",
    "~/Library/HTTPStorages/com.microspace.app",
    "~/Library/Preferences/com.microspace.app.plist",
  ]

  caveats <<~EOS
    First launch (Microspace is not notarized by Apple yet): if macOS says it can't verify it,
    click Done, then open System Settings > Privacy & Security and click "Open Anyway":
      open "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension"
    For exact sizes, allow Microspace in Privacy & Security > Full Disk Access.

    Primera vez: si macOS no deja abrir Microspace, ve a Ajustes del Sistema > Privacidad y
    seguridad y pulsa "Abrir igualmente". Para cifras exactas, permite Microspace en
    Privacidad y seguridad > Acceso total al disco.
  EOS
end
