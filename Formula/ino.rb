class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "1.0.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v1.0.1/ino-1.0.1-osx-arm64.tar.gz"
      sha256 "9ad7f02f38f0dd84b819c3050a308e0e3a6aac1a9366315a7cae67805bb2c854"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v1.0.1/ino-1.0.1-osx-x64.tar.gz"
      sha256 "77bc6f70de21eb3a0c297ab66a1f41f7ae9e5b5b6b3f50ac5f79b29820e0eddc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v1.0.1/ino-1.0.1-linux-arm64.tar.gz"
      sha256 "b58f93060ba3a57da3c70c5707038815786d4721fcbda482fdf794bf32a9fcff"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v1.0.1/ino-1.0.1-linux-x64.tar.gz"
      sha256 "0f2111ce51b3d1813684ce59f2decc65e9b107176965b586ad59a14ce4509641"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
