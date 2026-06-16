# seek-cli — DeepSeek API 命令行工具
class Seek < Formula
  desc "DeepSeek API 命令行薄壳, 兼容 DashScope 等 OpenAI 兼容服务"
  homepage "https://github.com/yzfly/seek-cli"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yzfly/seek-cli/releases/download/v0.1.1/seek_0.1.1_darwin_arm64.tar.gz"
      sha256 "dc3e000690fed73eaaa0008d0f3788c9dacbd845392d10a78e3dd2c4aed1cf0f"
    end
    on_intel do
      url "https://github.com/yzfly/seek-cli/releases/download/v0.1.1/seek_0.1.1_darwin_amd64.tar.gz"
      sha256 "80462952b22be33fa44bdacbfcf842f991708330749ab2239749ff82c12d9a5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yzfly/seek-cli/releases/download/v0.1.1/seek_0.1.1_linux_arm64.tar.gz"
      sha256 "acfe53e1fddf276633848d177c91c934f32d3b00fc6517b698363c5027cf2879"
    end
    on_intel do
      url "https://github.com/yzfly/seek-cli/releases/download/v0.1.1/seek_0.1.1_linux_amd64.tar.gz"
      sha256 "f3390245711f8e9656466550df2a2bb6a702e680a7b4784eef76ff27f1af732a"
    end
  end

  def install
    bin.install "seek"
  end

  test do
    assert_match "seek version", shell_output("#{bin}/seek --version")
  end
end
