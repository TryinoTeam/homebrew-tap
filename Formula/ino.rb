class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.14.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.4/ino-0.14.4-osx-arm64.tar.gz"
      sha256 "92f0bace925f973564ca15aedfdb44ac7ade7557aa173bad75af05484235a3ab"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.4/ino-0.14.4-osx-x64.tar.gz"
      sha256 "3f011235e82e02ee86b6016d113dc33149ef8cf05417aaa06ffa19b26fc4dfc2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.4/ino-0.14.4-linux-arm64.tar.gz"
      sha256 "da4d006886a91451a48520329b84018871f1a0c99e373589d7e3cc89a6287806"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.4/ino-0.14.4-linux-x64.tar.gz"
      sha256 "8b4b62c73f21abcf1f5e2bb14b62e80bf43cada97efd9abff70831a558181760"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
