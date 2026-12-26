class Synapse < Formula
  desc "Go-native code context engine for AI IDEs"
  homepage "https://github.com/keelwright-hq/synapse"
  version "0.6.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.6/synapse-darwin-arm64.tar.gz"
      sha256 "0eff1a81339db6b8c10431b64edff2b73ca081cd68bf05c18bd12ced96e78b3f"
    end
    on_intel do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.6/synapse-darwin-amd64.tar.gz"
      sha256 "7a0c59e85bacc6543a31bd4df7dd9ec3b69db9fd19034cce91e6a57f9cd58b3e"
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
