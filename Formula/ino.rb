class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.17.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.17.0/ino-0.17.0-osx-arm64.tar.gz"
      sha256 "3c4b1399ff564e909f679b9a9164f83b610736060a2eb12147fda5530004d683"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.17.0/ino-0.17.0-osx-x64.tar.gz"
      sha256 "e59b0ba99eb25b730c4abbac23558bb27081d66b3e40667d914ced506234fd7e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.17.0/ino-0.17.0-linux-arm64.tar.gz"
      sha256 "b4299f054e6a3ab4d97fda7ec51793eae2fc32c2c2ac50dc8d55a384843f2378"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.17.0/ino-0.17.0-linux-x64.tar.gz"
      sha256 "ee8f7b604bf4702d23974e60e7cc0cdfd399149bc87c9bc715fee6354fc2c4a4"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
