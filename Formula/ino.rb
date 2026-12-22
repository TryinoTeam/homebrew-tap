class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v1.0.0/ino-1.0.0-osx-arm64.tar.gz"
      sha256 "74ba05d9c472c9270b0a40420260cd09cc39fdddf2a221b983d245282bf7236c"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v1.0.0/ino-1.0.0-osx-x64.tar.gz"
      sha256 "a02ab5771ae5efa477ee8b979fcd600b5bd00ab144b4dfbd47861fd144f3b334"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v1.0.0/ino-1.0.0-linux-arm64.tar.gz"
      sha256 "7d2b0f8914b6544866699e04c3b786d96b111b8a8599fd074dda5ec9a4f6d1fd"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v1.0.0/ino-1.0.0-linux-x64.tar.gz"
      sha256 "7345d83fb25a4ddceb63d5f6073bbe9b9fca5aabf1f22e8384a7b00a0cdc9cd0"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
