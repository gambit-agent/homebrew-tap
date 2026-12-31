# Written by update.sh. Change it there.
class GambitAgent < Formula
  desc "Fast coding agent for the terminal, written in Blood"
  homepage "https://github.com/gambit-agent/gambit"
  # Older versions of Homebrew read "64" out of the address, from arm64.
  version "0.33.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.33.0/gambit-darwin-arm64.gz"
      sha256 "7397f90de9fc226d3d8841b18340b39bbcb3b9ca5a4d3ff1a8ddd612dec987a5"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.33.0/gambit-darwin-x64.gz"
      sha256 "ad9a680563003db187fab36961fe94abd51929f704c99949740db82472a52b7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.33.0/gambit-linux-arm64.gz"
      sha256 "aa66ca7a1eef39cede866dcfa5f546a354d13cc60ffa73fc588d0090f69e822d"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.33.0/gambit-linux-x64.gz"
      sha256 "ff3925791c38593a1246ba57e6fee7abe5901db65cbdb6ea46ab50415a74466e"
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
