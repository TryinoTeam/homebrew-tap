class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.17.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.17.1/ino-0.17.1-osx-arm64.tar.gz"
      sha256 "4a8ec5d2185f822d92cd303743a126673f57f5066354e788d13425f24bbce3c8"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.17.1/ino-0.17.1-osx-x64.tar.gz"
      sha256 "017017fe097261e1a9b9875a5fc8a72d186d18e06fa79577fda8b9670a726f79"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.17.1/ino-0.17.1-linux-arm64.tar.gz"
      sha256 "d404276d4419e7e131e52d2f38074f7863b6b5f30b4919a68ef4efca5881b05d"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.17.1/ino-0.17.1-linux-x64.tar.gz"
      sha256 "6339bb072e6a415466d48fc3d3d5d535f47daab268c7d8d653f97d18377efbe5"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
