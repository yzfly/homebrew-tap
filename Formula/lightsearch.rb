class Lightsearch < Formula
  desc "Web search CLI with HTTP API and MCP stdio"
  homepage "https://github.com/yzfly/LightSearch-releases"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/yzfly/LightSearch-releases/releases/download/v0.1.0/lightsearch-0.1.0-darwin-arm64.tar.gz"
      sha256 "54e74af7aae86367745d1b2d522032c3085305d3bf9aa129f828f9398e44be0d"
    end
    on_intel do
      url "https://github.com/yzfly/LightSearch-releases/releases/download/v0.1.0/lightsearch-0.1.0-darwin-x64.tar.gz"
      sha256 "670519473116ca15c4cef8a4d2109993ea71c9541627683740b876fe4c278c58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yzfly/LightSearch-releases/releases/download/v0.1.0/lightsearch-0.1.0-linux-arm64.tar.gz"
      sha256 "55875806a55d351bf135df3b52c0b676ec8e54e7c1d48bdf81edc898ad231007"
    end
    on_intel do
      url "https://github.com/yzfly/LightSearch-releases/releases/download/v0.1.0/lightsearch-0.1.0-linux-x64.tar.gz"
      sha256 "da3308a33496ec51499ae22286be6401be396fbdb23d62567b585f7dbf790c78"
    end
  end

  def install
    bin.install "lightsearch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lightsearch --version")
  end
end
