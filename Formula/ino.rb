class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.18.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.18.0/ino-0.18.0-osx-arm64.tar.gz"
      sha256 "4dd203744fff4911186b0c0b80514937012bf2289ef371a27320173cb0ae6cde"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.18.0/ino-0.18.0-osx-x64.tar.gz"
      sha256 "7bc732bfc69843deb7fc30d49072aad878648c521762db6e249092f16e0bd832"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.18.0/ino-0.18.0-linux-arm64.tar.gz"
      sha256 "a83782852cace1c9d097c3376f2da4752981eb9cf220c6cd4868c87e59cc3f49"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.18.0/ino-0.18.0-linux-x64.tar.gz"
      sha256 "f2beedab1567aa11f1ea72b60206d09a07970d79429a7c9de7a11ab3f740e5db"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
