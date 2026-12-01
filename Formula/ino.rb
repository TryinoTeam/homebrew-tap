class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.14.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.3/ino-0.14.3-osx-arm64.tar.gz"
      sha256 "60f733af9e30e3d7dd89ab8d091bda381e2b9cab045ab030ae782b553aafebe3"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.3/ino-0.14.3-osx-x64.tar.gz"
      sha256 "9faf27052aafb6bf142ae3679ed30825f045e48bc9c0ebcdaf3e3593fcaf6a2c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.3/ino-0.14.3-linux-arm64.tar.gz"
      sha256 "c24fcda55f60a6da8e98b78f99e2506c10b38517938be09277781da61079bf1e"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.3/ino-0.14.3-linux-x64.tar.gz"
      sha256 "d1a293703b7ab2c359bece890ee41235b38b30df31ae5628d46088be16f618f5"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
