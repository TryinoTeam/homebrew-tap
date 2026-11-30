class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.13.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.0/ino-0.13.0-osx-arm64.tar.gz"
      sha256 "ba99964936ddcaf1f42dbd3d26dec20510742b70df2404e5a19e10193456d9f8"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.0/ino-0.13.0-osx-x64.tar.gz"
      sha256 "e6d277f0eca78a740b55fd11e3bd8b73870cd1d83702c767b93ce05b5810e6d8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.0/ino-0.13.0-linux-arm64.tar.gz"
      sha256 "48d0fe6d9aaf4a51afec587095a7c0a14c1041b85302eaa949e30ddd1c7339ad"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.0/ino-0.13.0-linux-x64.tar.gz"
      sha256 "39e415bba619cfa5dd0d52375ecec45530d54fbb404fafc374d328d50e593bd0"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
