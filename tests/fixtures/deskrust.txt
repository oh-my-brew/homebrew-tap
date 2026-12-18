cask "deskrust" do
  version "1.5.5.2"
  sha256 "4a9ace89593e49e1084ce6a89b5bd7a3e25fd158204e728f2350214d0fdefef2"

  url "https://github.com/oh-my-brew/rustdeskx/releases/download/v#{version}/DeskRust-#{version}-arm64.zip"
  name "DeskRust"
  desc "Apple Silicon RustDesk rebrand for signed and notarized distribution"
  homepage "https://github.com/oh-my-brew/rustdeskx"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "DeskRust.app"

  uninstall quit: "com.omzcj.deskrust"

  zap trash: "~/Library/Preferences/com.omzcj.deskrust.plist"

  caveats <<~EOS
    DeskRust requires Screen & System Audio Recording and Accessibility
    permissions. Enable Input Monitoring if macOS requests it.

    For Tailscale Direct IP access, enable "Allow direct IP access" in
    DeskRust and connect to <Tailscale-IP-or-MagicDNS-name>:21118.
  EOS
end
