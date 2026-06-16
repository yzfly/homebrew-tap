# seek-cli — DeepSeek API 命令行工具
class Seek < Formula
  desc "DeepSeek API 命令行薄壳, 兼容 DashScope 等 OpenAI 兼容服务"
  homepage "https://github.com/yzfly/seek-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yzfly/seek-cli/releases/download/v0.1.0/seek_0.1.0_darwin_arm64.tar.gz"
      sha256 "9de5b8dbfce92eeea0f3fcb388ed95115adad0971492084e57efe49a476273d0"
    end
    on_intel do
      url "https://github.com/yzfly/seek-cli/releases/download/v0.1.0/seek_0.1.0_darwin_amd64.tar.gz"
      sha256 "c1b8c4e6194abe79e9f5d40f2e528cb1223f19e378f480739889e7931619a33b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/yzfly/seek-cli/releases/download/v0.1.0/seek_0.1.0_linux_arm64.tar.gz"
      sha256 "b974ac648ab562cc1999b3f573f85e7278d49ecaf4c55060a5f80f96aab0fb17"
    end
    on_intel do
      url "https://github.com/yzfly/seek-cli/releases/download/v0.1.0/seek_0.1.0_linux_amd64.tar.gz"
      sha256 "6b963bb73e2f3c6e31aba3d1b321ce6d968bc282947fdfb4e341a55ba71a2d70"
    end
  end

  def install
    bin.install "seek"
  end

  test do
    assert_match "seek version", shell_output("#{bin}/seek --version")
  end
end
