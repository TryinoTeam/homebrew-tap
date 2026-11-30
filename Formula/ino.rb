class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.13.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.3/ino-0.13.3-osx-arm64.tar.gz"
      sha256 "7176c0ba248552dce59f75b230d1caf1e19c9b3295edb8caa636e5950ea3a673"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.3/ino-0.13.3-osx-x64.tar.gz"
      sha256 "15b4fa60ab70559676b572efb3c02d73d72aa35f634434699760605c5e77e9b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.3/ino-0.13.3-linux-arm64.tar.gz"
      sha256 "6adfc3343f1ddf5b4ff248b6172d7e23ac271252f4b4910ba1af9e8f9f2150a6"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.3/ino-0.13.3-linux-x64.tar.gz"
      sha256 "95a1883590544def52b940e44f64afa16be94a4b9a1b094ad6f4ef9559f09b9f"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
