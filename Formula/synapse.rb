class Synapse < Formula
  desc "Go-native code context engine for AI IDEs"
  homepage "https://github.com/keelwright-hq/synapse"
  version "0.6.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.7/synapse-darwin-arm64.tar.gz"
      sha256 "b0378e43ad1fcd13046135281b4ceb217e4762d1117d45dbb084d781b3d3dd64"
    end
    on_intel do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.7/synapse-darwin-amd64.tar.gz"
      sha256 "a4abaa3f3000ac680ea1a4f64c60e4cd0afccaa0fd4efe6b4a12743c3888e4ea"
    end
  end

  def install
    binary = if Hardware::CPU.arm?
      "synapse-darwin-arm64"
    else
      "synapse-darwin-amd64"
    end
    bin.install binary => "synapse"
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/synapse version")
  end
end
