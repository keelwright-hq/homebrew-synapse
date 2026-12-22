class Synapse < Formula
  desc "Go-native code context engine for AI IDEs"
  homepage "https://github.com/keelwright-hq/synapse"
  version "0.6.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.4/synapse-darwin-arm64.tar.gz"
      sha256 "4fc8b2c4f4dd6a9b04c5f52ff0a8f9af1f2bd6bf9d39068cbe826e879aedf287"
    end
    on_intel do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.4/synapse-darwin-amd64.tar.gz"
      sha256 "5090b0591f494bf1b2acafa223532d51094ed38707e80e3cfb9b0989eab532ec"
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
