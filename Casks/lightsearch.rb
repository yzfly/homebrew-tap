cask "lightsearch" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "54e74af7aae86367745d1b2d522032c3085305d3bf9aa129f828f9398e44be0d",
         intel: "670519473116ca15c4cef8a4d2109993ea71c9541627683740b876fe4c278c58"

  url "https://github.com/yzfly/LightSearch-releases/releases/download/v#{version}/lightsearch-#{version}-darwin-#{arch}.tar.gz"
  name "LightSearch"
  desc "Web search CLI with HTTP API and MCP stdio"
  homepage "https://github.com/yzfly/LightSearch-releases"

  binary "lightsearch"
end
