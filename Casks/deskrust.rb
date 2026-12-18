cask "deskrust" do
  version "1.5.3.1"
  sha256 "d08bba2aa74a02555adb47f98469986d23b09d3f1db82ff5acf18aa7c0ac5451"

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
