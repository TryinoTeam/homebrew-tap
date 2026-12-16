class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.16.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.16.0/ino-0.16.0-osx-arm64.tar.gz"
      sha256 "f4081dbbf0060a3632e53ae5cb316dbb06fcb2612efe1a9089aafd0d8038a343"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.16.0/ino-0.16.0-osx-x64.tar.gz"
      sha256 "c14aa03c31b2cafce83d0a96066785a324cdc3a7dc674c70a6b4ecc6dfc1bee3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.16.0/ino-0.16.0-linux-arm64.tar.gz"
      sha256 "71589177b7658ef5bfe3254b5bd222d216278f76d8ab34906c08305bfb96aee6"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.16.0/ino-0.16.0-linux-x64.tar.gz"
      sha256 "611f9ca7789578946a31474deee1ebe3500cd354280d0cbe88762cf92ec48429"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
