class TcpingGo < Formula
  desc "Measure TCP connection and HTTP response times"
  homepage "https://github.com/cloverstd/tcping"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cloverstd/tcping/releases/download/v0.3.1/tcping-darwin-arm64-v0.3.1.tar.gz"
      sha256 "574b068d07361c49c8909d94af827e03b37524c4e96286cdc33f42b4ea9eda49"
    end
    on_intel do
      url "https://github.com/cloverstd/tcping/releases/download/v0.3.1/tcping-darwin-amd64-v0.3.1.tar.gz"
      sha256 "6c48b77c1d51a4701e400ca28f89bea7c93002cd4350ca7faa527ebd4d8eca60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cloverstd/tcping/releases/download/v0.3.1/tcping-linux-arm64-v0.3.1.tar.gz"
      sha256 "f7d4296c589a8fcda4a6311ffdc8bd74298d2d762e33a3057aca572120dab894"
    end
    on_intel do
      url "https://github.com/cloverstd/tcping/releases/download/v0.3.1/tcping-linux-amd64-v0.3.1.tar.gz"
      sha256 "6c7143eb502bd75c70ee78ad72024267a8f413b85d7a93b41080213d3867cb01"
    end
  end

  conflicts_with "tcping", because: "both install a tcping binary"

  def install
    bin.install "tcping"
  end

  test do
    assert_match "version: v#{version}", shell_output("#{bin}/tcping --version")
  end
end
