# Written by update.sh. Change it there.
class GambitAgent < Formula
  desc "Fast coding agent for the terminal, written in Blood"
  homepage "https://github.com/gambit-agent/gambit"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.27.1/gambit-darwin-arm64.gz"
      sha256 "0b0995f2d2a76e1cd61f9e7f903c86cc51c76f6f42e63e6bf519eeba36f20213"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.27.1/gambit-darwin-x64.gz"
      sha256 "2117b98512c59ac4e684311babc6680769bf4e1936d7a776249dfba76dabaa96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.27.1/gambit-linux-arm64.gz"
      sha256 "e88d59fee4568dffc37638db7271d6be94b31adaab84b4316273695980796935"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.27.1/gambit-linux-x64.gz"
      sha256 "388db74688f456009db7d7c5fe73a86c8633d03ee8d6cc45eb959c92a3532e87"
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
