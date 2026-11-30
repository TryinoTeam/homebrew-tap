class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.13.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.1/ino-0.13.1-osx-arm64.tar.gz"
      sha256 "3a3829b935fef1ae0c665253d04d8071a3d955017bb4caaf41275d0b9ff21d2c"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.1/ino-0.13.1-osx-x64.tar.gz"
      sha256 "d03bd5a4a1a8cb5cc1027cac953f4654da21d4f94d01b4b595506f59bc1764da"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.1/ino-0.13.1-linux-arm64.tar.gz"
      sha256 "6010efbd7fe34374cf31b9eb380efcab191c7ec4d7fb2d948fbc8fc8df9310f3"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.13.1/ino-0.13.1-linux-x64.tar.gz"
      sha256 "86f5a55e0837fc60d25dba29776903274a844ef443eb35a23e99329d6cf2ebd8"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
