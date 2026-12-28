cask "aeromouse" do
  version "0.1.0"
  sha256 "cfb4700f22d9c4927cd7dcbd2507bc3f0c5eae4dee0488d9e33b31267ae324f6"

  url "https://github.com/Chaitanya-Shahare/aeromouse/releases/download/v#{version}/AeroMouse-#{version}.zip"
  name "AeroMouse"
  desc "Switches AeroSpace workspaces with a mouse or trackpad"
  homepage "https://chaitanyashahare.com/aeromouse/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "AeroMouse.app"

  # The app is ad-hoc signed, not notarized, so Gatekeeper would block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/AeroMouse.app"]
  end

  uninstall quit: "com.chaitanya.aeromouse"

  zap trash: "~/Library/Preferences/com.chaitanya.aeromouse.plist"

  caveats <<~EOS
    AeroMouse needs AeroSpace, installed and running:
      https://github.com/nikitabobko/AeroSpace

    Open AeroMouse from Applications, then turn it on in
    System Settings → Privacy & Security → Accessibility.

    macOS ties this permission to the exact build. After an upgrade, or if you
    used another build before, remove AeroMouse from that list with the minus
    button, open it again and turn it back on.
  EOS
end
