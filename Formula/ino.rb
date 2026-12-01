class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.14.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.5/ino-0.14.5-osx-arm64.tar.gz"
      sha256 "4c29adba165ef16b328ba3dd540a66597a66cb6f463044f062bc2804ecbcf9e2"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.5/ino-0.14.5-osx-x64.tar.gz"
      sha256 "4c267cbecdd72ce8d320347f8a304005f405f90253760bdf3d46c7a58351512b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.5/ino-0.14.5-linux-arm64.tar.gz"
      sha256 "0f31707b807e1cf1ecf83cc88896fc8aaf78474fce07b97fa1601e47b4b260d0"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.5/ino-0.14.5-linux-x64.tar.gz"
      sha256 "d2f261cddf8b5d6dcf0dc1b984d52afe4728d3c3ad9dba4592fe0affc069d3c8"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
