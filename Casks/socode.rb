cask "socode" do
  version "0.1.27"
  sha256 "9e6f2e630965f3bf6d79e13194e913fdeb8ec73d3ab3f689d6eb659890e1a8de"

  url "https://github.com/socodehq/socode/releases/download/v#{version}/SOCode-#{version}-arm64.dmg"
  name "SOCode"
  desc "IDE for coding agents"
  homepage "https://socode.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "SOCode.app"

  zap trash: [
    "~/Library/Application Support/SOCode",
    "~/Library/Caches/dev.socode.desktop",
    "~/Library/Caches/SOCode",
    "~/Library/HTTPStorages/dev.socode.desktop",
    "~/Library/HTTPStorages/dev.socode.desktop.binarycookies",
    "~/Library/Logs/SOCode",
    "~/Library/Preferences/dev.socode.desktop.plist",
    "~/Library/WebKit/dev.socode.desktop",
  ]
end
