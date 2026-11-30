class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.12.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.12.0/ino-0.12.0-osx-arm64.tar.gz"
      sha256 "0a24e8f5e0c57ca8d79b553d82a171a6bd3e3923d6376ffa672aa89c59a845d5"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.12.0/ino-0.12.0-osx-x64.tar.gz"
      sha256 "5a393e13cfb579efbe13899b3d4bbda6b762431751190937e8818ee6a47e3b49"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.12.0/ino-0.12.0-linux-arm64.tar.gz"
      sha256 "ec969b41bdd4c43f0b04c0ceee91d3995ce31c7181ecf8fbbc2dff602bfea31f"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.12.0/ino-0.12.0-linux-x64.tar.gz"
      sha256 "30b8808a9a91b72f66c88d396ad6a5589231eb3b1b267d9237901af27e1b4697"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
