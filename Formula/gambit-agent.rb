# Written by update.sh. Change it there.
class GambitAgent < Formula
  desc "Fast coding agent for the terminal, written in Blood"
  homepage "https://github.com/gambit-agent/gambit"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.28.1/gambit-darwin-arm64.gz"
      sha256 "590742d510c44df95b8ae5bff0bacf6c2f077ed3cd0b7bc52201d3dee39aac4e"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.28.1/gambit-darwin-x64.gz"
      sha256 "7c27b8843d7d629c7a7a678dd028c4c0e229cfde157ef6d7db6c8b5a4eb06c96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.28.1/gambit-linux-arm64.gz"
      sha256 "a3e54ee4ec78cbdfd1a1a5bd8c5615a46325b7ec3b3aca2dc891b05409cd7a2c"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.28.1/gambit-linux-x64.gz"
      sha256 "d936cf1b4cbdfe69062109940d2d9f2e525b28dca090367cdc26b37f32e1d91c"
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
