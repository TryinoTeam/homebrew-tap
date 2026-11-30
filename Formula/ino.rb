class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.14.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.0/ino-0.14.0-osx-arm64.tar.gz"
      sha256 "508d62e099a0bac1086c9df364f0eda1b0e28a38229773b76ef90517cc511621"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.0/ino-0.14.0-osx-x64.tar.gz"
      sha256 "b8847299f186d10c435a9551f39efb0991972c0090ac4256bdcd4e991c72eeae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.0/ino-0.14.0-linux-arm64.tar.gz"
      sha256 "4d26222718e07ada990bdb549800de27b66ad250bf88b9614188cc4e7f964f3e"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.14.0/ino-0.14.0-linux-x64.tar.gz"
      sha256 "b459bab82bdf701ef5465a2f499a616e4a485933735e295c489afe4d8c6c527c"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
