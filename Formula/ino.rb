class Ino < Formula
  desc "Ino Loyalty command line and local MCP server"
  homepage "https://github.com/TryinoTeam/ino-cli"
  version "1.0.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v1.0.2/ino-1.0.2-osx-arm64.tar.gz"
      sha256 "b6d2a6e1ff1a11796a3cba4b8abf0b2f4dc15fd3fad32eaa6fa2698e18415b9f"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v1.0.2/ino-1.0.2-osx-x64.tar.gz"
      sha256 "53aecb0d744b96a78d3cfdde5d62bac1913936d4e794973706591083d125c940"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v1.0.2/ino-1.0.2-linux-arm64.tar.gz"
      sha256 "6d11c3271057938f75b2396907d8f26e71ffb2d1e718db43798990a681e8b649"
    else
      url "https://github.com/TryinoTeam/ino-cli/releases/download/v1.0.2/ino-1.0.2-linux-x64.tar.gz"
      sha256 "0a5ab5fef87020ce7c9389ff415236cc7f3b87ec6ce936b367d9b614fba1d764"
    end
  end

  def install
    bin.install "ino"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ino --version")
  end
end
