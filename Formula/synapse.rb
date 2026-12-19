class Synapse < Formula
  desc "Go-native code context engine for AI IDEs"
  homepage "https://github.com/keelwright-hq/synapse"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.0/synapse-darwin-arm64.tar.gz"
      sha256 "3ee56d603030474c5ff21e4fd082ad7c7889857297a764321ef8269b55b3fd10"
    end
    on_intel do
      url "https://github.com/keelwright-hq/synapse/releases/download/v0.6.0/synapse-darwin-amd64.tar.gz"
      sha256 "16e188a49edccbeab0c5b8ff383da82f4adb82c17cd715d5e140924fdcd0d145"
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
