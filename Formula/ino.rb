class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.14.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.1/ino-0.14.1-osx-arm64.tar.gz"
      sha256 "cac70a9d652f5262915462ec5d90a637817112fd652df935070b2a93d13e0d34"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.1/ino-0.14.1-osx-x64.tar.gz"
      sha256 "67d8fadebc1d5e5c7dd355fd1bd5969bdebfbab1a9a280dfba0bd66eccffee65"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.1/ino-0.14.1-linux-arm64.tar.gz"
      sha256 "25ebb0c408f7e6f64c78d63c710afdc84831eef84d3a86772264ab615ce22899"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.1/ino-0.14.1-linux-x64.tar.gz"
      sha256 "4e35af05a2d03c55699eae609a68d480ba66f9e60e3e5b67e9f11d756e8e097c"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
