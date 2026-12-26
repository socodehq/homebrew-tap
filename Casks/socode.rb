cask "socode" do
  version "0.1.25"
  sha256 "183fec008613cc0af3dae0bf68dbbed00951a35ceb5f64461d8ad548873ded94"

  url "https://github.com/socodehq/socode/releases/download/v#{version}/SOCode-#{version}-arm64.dmg",
      verified: "github.com/socodehq/socode/"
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
