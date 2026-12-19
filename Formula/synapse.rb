class Synapse < Formula
  desc "Go-native code context engine for AI IDEs"
  homepage "https://github.com/keelwright-hq/synapse"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.1/synapse-darwin-arm64.tar.gz"
      sha256 "4511b82431631f3867a23094245442c94c97b15966357b0f4ed7fe0393b5f2e7"
    end
    on_intel do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.1/synapse-darwin-amd64.tar.gz"
      sha256 "b5db6b2c2698f7a2c71da012db2cd6c649074ca2a429e216f8ffdca99da3adff"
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
