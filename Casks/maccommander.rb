cask "maccommander" do
  version "1.2.0"
  sha256 "a37c2bafd86027f684644fed835dd2c6d6d921bb1e38bb50e21a7132c0048aac"

  url "https://github.com/shencanming/MacCommander/releases/download/v#{version}/MacCommander-#{version}-arm64.dmg"
  name "MacCommander"
  desc "Full-machine macOS Local Agent MCP with sandbox-exec isolation and Chrome V2.1 guards"
  homepage "https://github.com/shencanming/MacCommander"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "MacCommander.app"

  zap trash: [
    "~/Library/Application Support/MacCommander",
    "~/Library/Caches/MacCommander",
    "~/Library/Preferences/com.shencanming.maccommander.plist",
  ]

  caveats <<~EOS
    MacCommander uses ad-hoc code signing for open-source releases.
    If macOS Gatekeeper blocks the first launch, click "Open Anyway" in
    System Settings -> Privacy & Security, or run:
      xattr -cr /Applications/MacCommander.app
  EOS
end
