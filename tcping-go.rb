class TcpingGo < Formula
  desc "Measure TCP connection and HTTP response times"
  homepage "https://github.com/cloverstd/tcping"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cloverstd/tcping/releases/download/v0.3.0/tcping-darwin-arm64-v0.3.0.tar.gz"
      sha256 "73ab89a992629fe591bc4c123a8316483908e2b53af15735d04439f19af346cf"
    end
    on_intel do
      url "https://github.com/cloverstd/tcping/releases/download/v0.3.0/tcping-darwin-amd64-v0.3.0.tar.gz"
      sha256 "4bd054543bd1eabb43ab99169aa35f0ce0663c9a4815596786b1286a4154a226"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cloverstd/tcping/releases/download/v0.3.0/tcping-linux-arm64-v0.3.0.tar.gz"
      sha256 "3a0145d9d798a8ac7e7d7deffc739bf82656a6f3b72bfa5e4c8f6301b3d1e922"
    end
    on_intel do
      url "https://github.com/cloverstd/tcping/releases/download/v0.3.0/tcping-linux-amd64-v0.3.0.tar.gz"
      sha256 "3bf9b0f015662bb6d46b2ac1d8c74643f10805fd67f4f0a930603791f24713e9"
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
