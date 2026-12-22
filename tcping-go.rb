class TcpingGo < Formula
  desc "Measure TCP connection and HTTP response times"
  homepage "https://github.com/cloverstd/tcping"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cloverstd/tcping/releases/download/v0.2.0/tcping-darwin-arm64-v0.2.0.tar.gz"
      sha256 "8d489c14c0d2ef1023f57b80a3bde17d54a64e52700fdc77b24e506de6f58914"
    end
    on_intel do
      url "https://github.com/cloverstd/tcping/releases/download/v0.2.0/tcping-darwin-amd64-v0.2.0.tar.gz"
      sha256 "0133161f23ac70e22c97107fba9dfc894128acec7afce73658495eaa003a26b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cloverstd/tcping/releases/download/v0.2.0/tcping-linux-arm64-v0.2.0.tar.gz"
      sha256 "57a85868cb99323d78f4a9fb89722c477a10f93a65d52a7d02d401d25a300daf"
    end
    on_intel do
      url "https://github.com/cloverstd/tcping/releases/download/v0.2.0/tcping-linux-amd64-v0.2.0.tar.gz"
      sha256 "631c51aa35858f1dbad2f8a37ff2912728110bf576b4fa3bee35e9860eef3e0d"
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
