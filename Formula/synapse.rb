class Synapse < Formula
  desc "Go-native code context engine for AI IDEs"
  homepage "https://github.com/keelwright-hq/synapse"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.5.0/synapse-darwin-arm64.tar.gz"
      sha256 "c7709fdef4cbf79d353c4a71160f182373f2947c0496f929d464930a8188fe29"
    end
    on_intel do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.5.0/synapse-darwin-amd64.tar.gz"
      sha256 "9353587559efed556e866a14fc876b64409c66e417b39dad58f5c6c255b18100"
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
