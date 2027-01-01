cask "socode" do
  version "0.1.29"
  sha256 "2bbb2615b962896cf85564f8a0128f3141d6798d23a29dabfb6284e672cb6a89"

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
