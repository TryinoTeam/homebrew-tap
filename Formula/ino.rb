class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.18.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.18.1/ino-0.18.1-osx-arm64.tar.gz"
      sha256 "700a79967894939836f1dbb6c28f8dc3971f5beb6e101f01f5085dd6a3608108"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.18.1/ino-0.18.1-osx-x64.tar.gz"
      sha256 "38e6c2558310b38a4b49ebf2c2c72cba5ff2787f93178fface7d0f0bd535c639"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.18.1/ino-0.18.1-linux-arm64.tar.gz"
      sha256 "fb806da559aa3b4f217c2fa20910cedd145a600cf83cc316e1a5c5b9c6bc864c"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.18.1/ino-0.18.1-linux-x64.tar.gz"
      sha256 "006b86a1963da78d8713c4473e3540a768106707be7b9d9a8303ee5634aadea7"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
