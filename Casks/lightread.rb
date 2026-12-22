cask "lightread" do
  arch arm: "aarch64", intel: "x64"

  version "2.16.2"
  sha256 arm:   "ba61f8a2e10be3fb5451a8d89f7007e34749c7705be9c580fbcf0e610e48c62d",
         intel: "4d892916a4107ce1a0dcbc6d50cbaea937d984df61a35f1624ea321365d79080"

  url "https://github.com/yzfly/LightRead/releases/download/v#{version}/LightRead_#{version}_#{arch}.dmg",
      verified: "github.com/yzfly/LightRead/"
  name "LightRead"
  name "轻阅"
  desc "Local-first ebook and paper reader"
  homepage "https://code.jiangshu.ai/LightRead/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "LightRead.app"

  zap trash: [
    "~/Library/Application Support/com.yzfly.lightread",
    "~/Library/Caches/com.yzfly.lightread",
    "~/Library/Logs/com.yzfly.lightread",
    "~/Library/Preferences/com.yzfly.lightread.plist",
    "~/Library/Saved Application State/com.yzfly.lightread.savedState",
    "~/Library/WebKit/com.yzfly.lightread",
  ]
end
