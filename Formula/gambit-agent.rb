# Written by update.sh. Change it there.
class GambitAgent < Formula
  desc "Fast coding agent for the terminal, written in Blood"
  homepage "https://github.com/gambit-agent/gambit"
  # Older versions of Homebrew read "64" out of the address, from arm64.
  version "0.34.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.34.0/gambit-darwin-arm64.gz"
      sha256 "eabb99e103de7a2cc2078ecd240c982adc20e8296a946cd0b84cb9724b66ca2f"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.34.0/gambit-darwin-x64.gz"
      sha256 "9bd23391fd79100981c6da90f55c14e19c2456bfc2e0c4afb775cfa0c685a239"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.34.0/gambit-linux-arm64.gz"
      sha256 "300ab1eaeec958b469f928cb9d19140f48bf114768d8890fd473a5efe7ae14da"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.34.0/gambit-linux-x64.gz"
      sha256 "ff0d6d9820dbe8280557090411675173ecf80980030ac8a359a24716a2578dea"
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
