# Written by update.sh. Change it there.
class GambitAgent < Formula
  desc "Fast coding agent for the terminal, written in Blood"
  homepage "https://github.com/gambit-agent/gambit"
  # Older versions of Homebrew read "64" out of the address, from arm64.
  version "0.34.2"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.34.2/gambit-darwin-arm64.gz"
      sha256 "9c18a7c76ace94d6933c8eaed9d532e050e81a4fe43f880c523cde5c3f7b72ba"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.34.2/gambit-darwin-x64.gz"
      sha256 "846b700475be18b16da82fcda2ec4fbfdf8f37a66814b7be3350950b83d2feaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.34.2/gambit-linux-arm64.gz"
      sha256 "cccc0debdef74f5b0c6968869c81e6f8fd0661f7a3047901aef124226ae91437"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.34.2/gambit-linux-x64.gz"
      sha256 "204b169e6c16b9dd0a4e1e3b32eafdb0c45299561926ef3c3d1f83f6092e8db9"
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
