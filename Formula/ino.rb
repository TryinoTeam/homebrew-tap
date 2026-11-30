class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.13.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.2/ino-0.13.2-osx-arm64.tar.gz"
      sha256 "1873a59d15a961168be60d2abe9ab63216769281f6dc0301c7c251e1b803b99c"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.2/ino-0.13.2-osx-x64.tar.gz"
      sha256 "d08018501cfaf4f97bb97d7b787420ec64e6517a925b50c285c4dd1881080ce8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.2/ino-0.13.2-linux-arm64.tar.gz"
      sha256 "1598c30a14e69efc3eab4869282743dcbc182fdbf3f9b7bea51493d68eb76547"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.2/ino-0.13.2-linux-x64.tar.gz"
      sha256 "e7bc92c1bbd791ae1542597a2df4215b8e96ade1c1af9c3734cf901e94f56296"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
