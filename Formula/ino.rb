class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.11.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.11.0/ino-0.11.0-osx-arm64.tar.gz"
      sha256 "b2ad71ab470e3d9ce8e86e6a5f49ea667aa65fb05c18723cfae3ab5a9a99301b"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.11.0/ino-0.11.0-osx-x64.tar.gz"
      sha256 "c0baa270a52216cb23479788706d1ccd876e14ab169b8e28a4c870ce68afe1f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.11.0/ino-0.11.0-linux-arm64.tar.gz"
      sha256 "f65346d3f677be918b7d62b02417ddd08a7ded3365c5659ad29bce92ff5675b4"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.11.0/ino-0.11.0-linux-x64.tar.gz"
      sha256 "86dbf8dde6396e9932bda72198738cd5f1ee5321e62e789e7db424f52e4eb7d8"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
