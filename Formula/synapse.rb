class Synapse < Formula
  desc "Go-native code context engine for AI IDEs"
  homepage "https://github.com/keelwright-hq/synapse"
  version "0.6.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.3/synapse-darwin-arm64.tar.gz"
      sha256 "71684bda9b63f024c93676e550c3dc078ff90e52866fe87d77a8fdb3d0806902"
    end
    on_intel do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.3/synapse-darwin-amd64.tar.gz"
      sha256 "6bbad8b785e75e0d10437e9d974febda9d11366d375f20c6024d02b19646870b"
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
