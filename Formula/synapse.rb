class Synapse < Formula
  desc "Go-native code context engine for AI IDEs"
  homepage "https://github.com/keelwright-hq/synapse"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.1.0/synapse-darwin-arm64.tar.gz"
      sha256 "bd5614859e8b973cc4c4ccd9cf3ebc58440b8fe904ba2bacee20dd5520745d13"
    end
    on_intel do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.1.0/synapse-darwin-amd64.tar.gz"
      sha256 "660c7ce9c78dc8ada91e32596db13452dd39f5d91eb80fc433183a00197e068d"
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
