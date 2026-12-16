class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.15.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.15.0/ino-0.15.0-osx-arm64.tar.gz"
      sha256 "132fd0477982b224350b2cce608067baca8dc19e129f062038cb38fc6cfcefaf"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.15.0/ino-0.15.0-osx-x64.tar.gz"
      sha256 "8c8c10db038213310baf9ba5a49c98c0d78372c31095265f691b366b24424939"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.15.0/ino-0.15.0-linux-arm64.tar.gz"
      sha256 "418a099158f3aa53d63b99f5025d2378df2605ecc2de42f37cf403794d966c0e"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.15.0/ino-0.15.0-linux-x64.tar.gz"
      sha256 "2677f257414a1ad16318fef29f089850adace198e42f5577124c9bd6277fcda3"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
