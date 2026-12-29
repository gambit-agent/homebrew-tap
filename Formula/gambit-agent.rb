# Written by update.sh. Change it there.
class GambitAgent < Formula
  desc "Fast coding agent for the terminal, written in Blood"
  homepage "https://github.com/gambit-agent/gambit"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.28.0/gambit-darwin-arm64.gz"
      sha256 "d18c4c38ac8fed8012f7f380a2577d96cbc37240337f8fa76962e6593f2e56ed"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.28.0/gambit-darwin-x64.gz"
      sha256 "6a4bb0fffe374aaa5d199679bad98968b9d9020cbddd6e38f6d886191a661edd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.28.0/gambit-linux-arm64.gz"
      sha256 "d44053353d0e309d833f6a6502dc13a363ef0ccd2a616294db480269c1665d9d"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.28.0/gambit-linux-x64.gz"
      sha256 "20951ac80235fb08d31fb0b4a6832664abe5e836f979603327bc58b11b9df80d"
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
