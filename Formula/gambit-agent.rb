# Written by update.sh. Change it there.
class GambitAgent < Formula
  desc "Fast coding agent for the terminal, written in Blood"
  homepage "https://github.com/gambit-agent/gambit"
  version "0.27.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.27.0/gambit-darwin-arm64.gz"
      sha256 "932e0487b55662de99e6b6fdbfa68d26bc4f4fa2a1c85dd10ac4cdec2e592647"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.27.0/gambit-darwin-x64.gz"
      sha256 "a6ac83f8aa4a129c65ba091340a0f910afef9e3a728a678165a2e09e4738d49a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.27.0/gambit-linux-arm64.gz"
      sha256 "06b27bd33976463229e75df939e935f18704b2e3bc261be3b38c126fe3cf7a3e"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.27.0/gambit-linux-x64.gz"
      sha256 "df0d413553de120d3f1e145c094d221c0b23c50d8df4df8de097152fdca8670c"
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
