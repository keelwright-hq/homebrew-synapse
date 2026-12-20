class Synapse < Formula
  desc "Go-native code context engine for AI IDEs"
  homepage "https://github.com/keelwright-hq/synapse"
  version "0.6.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.2/synapse-darwin-arm64.tar.gz"
      sha256 "11fd20a9ef4fc58e3b6406ab29fea0874cf7d1b05aa55d20ae3e83c3ebae4047"
    end
    on_intel do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.2/synapse-darwin-amd64.tar.gz"
      sha256 "0614642e11074fc744932b9740653ab3bcbcec5c2ac33f1e13f0ba7e46c68044"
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
