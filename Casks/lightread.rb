cask "lightread" do
  arch arm: "aarch64", intel: "x64"

  version "2.20.0"
  sha256 arm:   "0ec8483a43153848b382243d3983828e51cd562cce1dc42dba6a0adfe6000c9e",
         intel: "e980388bfb2da18cbc7eff6ac0cbaeff17c57b20707c23baaae825cef64c958a"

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
