class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.10.0/ino-0.10.0-osx-arm64.tar.gz"
      sha256 "3ad25331a41a4ad463d22f1abe34fe008e7eed9bb7abf1aaccfe1919de6cb9a2"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.10.0/ino-0.10.0-osx-x64.tar.gz"
      sha256 "40e05dd54251e550625899b70c9aaaaab84f61ca16eb871b0b0b0d5e89b7a331"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.10.0/ino-0.10.0-linux-arm64.tar.gz"
      sha256 "dcca7d8a68bc3b924268d27e5806ce12cba7e53dd8e262df937ddcbdf501f361"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.10.0/ino-0.10.0-linux-x64.tar.gz"
      sha256 "e06fb8e01ab46389dd584d3f0af3674c45f8b263aa9434f736b566d42f9c3ce8"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
