cask "lightread" do
  arch arm: "aarch64", intel: "x64"

  version "2.16.3"
  sha256 arm:   "873e13b9852f52532b97062ca2f3636e04a9246b11a5672a161c1586a4cbbfaf",
         intel: "24e1a5ef731378e90527c37b77456754de2aeefcd2610743941e65127d93c466"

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
