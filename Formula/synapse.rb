class Synapse < Formula
  desc "Go-native code context engine for AI IDEs"
  homepage "https://github.com/keelwright-hq/synapse"
  version "0.5.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.5.2/synapse-darwin-arm64.tar.gz"
      sha256 "f8468d1cf2b486eb51ab1f3b4913967d457e4cbb1d6e066f311ad2f2628c0d4d"
    end
    on_intel do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.5.2/synapse-darwin-amd64.tar.gz"
      sha256 "cfe97c105254b8fe97903930a122c5e8bc3ad99d8aae43a45c3609a99f3deefe"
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
