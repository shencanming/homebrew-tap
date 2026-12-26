cask "maccommander" do
  version "1.2.1"
  sha256 "c28fb6f47c2dba43344c11e5eb3b71742928ab38c84b66b841794363df968587"

  url "https://github.com/shencanming/MacCommander/releases/download/v#{version}/MacCommander-#{version}-arm64.dmg"
  name "MacCommander"
  desc "Full-machine macOS Local Agent MCP with sandbox-exec, Chrome V2.1 guards, and double-Esc killswitch"
  homepage "https://github.com/shencanming/MacCommander"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "MacCommander.app"

  zap trash: [
    "~/Library/Application Support/MacCommander",
  ]
end
