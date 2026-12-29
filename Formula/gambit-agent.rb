# Written by update.sh. Change it there.
class GambitAgent < Formula
  desc "Fast coding agent for the terminal, written in Blood"
  homepage "https://github.com/gambit-agent/gambit"
  # Older versions of Homebrew read "64" out of the address, from arm64.
  version "0.29.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.29.0/gambit-darwin-arm64.gz"
      sha256 "91c28acf9aba2ed3f9bb73600c1c2c361ce9bdbb569deae49d36924b9883a4e6"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.29.0/gambit-darwin-x64.gz"
      sha256 "6dfe6c4b37ddf8fcb8ef07e58a7ad51cb786746538df1ff0ec5373b08b879465"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.29.0/gambit-linux-arm64.gz"
      sha256 "229c5b3e861fba2211447e1c7599449b7aba50bce0932f1087767a630fe30ecd"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.29.0/gambit-linux-x64.gz"
      sha256 "0a8d74169fbfedd315bfb7331e87206be38ea07b5d05b81d44bbbb57aa9fe9ea"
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
