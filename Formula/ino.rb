class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.14.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.2/ino-0.14.2-osx-arm64.tar.gz"
      sha256 "15d3940da55822d15d556ae4f26024ccad06dd91e9bbaafbe5f7028b5eec0ee4"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.2/ino-0.14.2-osx-x64.tar.gz"
      sha256 "3b637265c401b4bd0d95c4905b6aea9786f2b35a64467ef584db36706ed0f76d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.2/ino-0.14.2-linux-arm64.tar.gz"
      sha256 "3bc40d00ae6130850231e15efdd927016825f76199d09d54bd02ba38944f505e"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.2/ino-0.14.2-linux-x64.tar.gz"
      sha256 "c5e443d6b1ae59de1864aa06ac91b794cd530296d941ec34483c4b557b654228"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
