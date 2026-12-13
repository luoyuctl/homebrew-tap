class Agenttrace < Formula
  desc "TUI observability for AI coding-agent session history, cost, latency, and anomalies"
  homepage "https://github.com/luoyuctl/agenttrace"
  version "0.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/luoyuctl/agenttrace/releases/download/v0.11.0/agenttrace-darwin-arm64"
      sha256 "1df43a9b6abf04702fb17f6baf73fb8269ca835ac5d25b8d63fa8457d9d2106e"
    else
      url "https://github.com/luoyuctl/agenttrace/releases/download/v0.11.0/agenttrace-darwin-amd64"
      sha256 "c2570148e6b4307225505ddb1320856be22a2214d494606cca9701240ec9142e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/luoyuctl/agenttrace/releases/download/v0.11.0/agenttrace-linux-arm64"
      sha256 "c5c2aa3646828240c89de922c5737172dbad0108f90d7f5f78e67947adbd8443"
    else
      url "https://github.com/luoyuctl/agenttrace/releases/download/v0.11.0/agenttrace-linux-amd64"
      sha256 "be0d47bccc3dc1509697703c33c5d6df1732c00f16b6bd9ae874360e9e4c587a"
    end
  end

  def install
    bin.install Dir["agenttrace-*"].first => "agenttrace"
    chmod 0755, bin/"agenttrace"
  end

  test do
    assert_match "agenttrace v0.11.0", shell_output("\#{bin}/agenttrace --version")
  end
end
