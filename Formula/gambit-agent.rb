# Written by update.sh. Change it there.
class GambitAgent < Formula
  desc "Fast coding agent for the terminal, written in Blood"
  homepage "https://github.com/gambit-agent/gambit"
  # Older versions of Homebrew read "64" out of the address, from arm64.
  version "0.34.1"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.34.1/gambit-darwin-arm64.gz"
      sha256 "ee96ecb540cc9d8ce6c00e8709062e2237e01d47b72ea11c1bb99044677d29d5"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.34.1/gambit-darwin-x64.gz"
      sha256 "a7d87227acb0c0441fe5da684adf35ba846ca6eab55e356011eb7c21074486c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.34.1/gambit-linux-arm64.gz"
      sha256 "312dbbd353b01cf2d9f57bf390b15106dade4052a4da6b04752f4228d1696a6b"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.34.1/gambit-linux-x64.gz"
      sha256 "689ada2084e11fc668d6feee5f14ff8a449e1ea7a5ff49f57719b5553713d97b"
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
