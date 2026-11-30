class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.9.0/ino-0.9.0-osx-arm64.tar.gz"
      sha256 "d6ab66c08c82cd9d9d7f565dda4fca8b0576578dfbfec626f812c387b809ff0d"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.9.0/ino-0.9.0-osx-x64.tar.gz"
      sha256 "c1f04e04916ca6889e9ebb246a8800b1f338d8941f4c8cd288acda56e10840b4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.9.0/ino-0.9.0-linux-arm64.tar.gz"
      sha256 "eb2af70f22f1f77d680fdc4d3868ebe3f8191301f0c97afb78cb0c9c562dabfa"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v0.9.0/ino-0.9.0-linux-x64.tar.gz"
      sha256 "600ab63f52499c54dc6bd98e2a2efc2918a61976ea01b98383ff3ce9a661d15a"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
