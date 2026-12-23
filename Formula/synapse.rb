class Synapse < Formula
  desc "Go-native code context engine for AI IDEs"
  homepage "https://github.com/keelwright-hq/synapse"
  version "0.6.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.5/synapse-darwin-arm64.tar.gz"
      sha256 "cff4235109e44db80e94dd55a022e9eeed4f5bee311590a0bdca528189efec59"
    end
    on_intel do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.5/synapse-darwin-amd64.tar.gz"
      sha256 "c33f2beecf708d4adfea2c7c6fe3763c015d2117ddfa037b4786bf61625d9728"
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
