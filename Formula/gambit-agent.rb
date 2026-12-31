# Written by update.sh. Change it there.
class GambitAgent < Formula
  desc "Fast coding agent for the terminal, written in Blood"
  homepage "https://github.com/gambit-agent/gambit"
  # Older versions of Homebrew read "64" out of the address, from arm64.
  version "0.32.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.32.0/gambit-darwin-arm64.gz"
      sha256 "dcf9a05fd7c99ada6914830cb51732467bb3abe3c29361845d6437ebc19259dc"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.32.0/gambit-darwin-x64.gz"
      sha256 "de2c62cb2b49b94c2780159b31148d70b17b05e5a226510a474ef7fdcf6255d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.32.0/gambit-linux-arm64.gz"
      sha256 "158704cab695c403fb42bf419a4e932d0e64f8d3e0dc3efc560bb5a308880573"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.32.0/gambit-linux-x64.gz"
      sha256 "654a977987d6d440fab084c1df937264eb7e217683465b9414aa6faf3edaa4d6"
    end
  end

  conflicts_with "gambit", because: "both install a `gambit` command"

  def install
    bin.install Dir["gambit-*"].first => "gambit"
  end

  def caveats
    <<~EOS
      Start it in a project with: gambit
      Get new versions with "brew upgrade gambit-agent", not with "gambit update".
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gambit --version")
  end
end
