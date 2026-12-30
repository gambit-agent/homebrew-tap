# Written by update.sh. Change it there.
class GambitAgent < Formula
  desc "Fast coding agent for the terminal, written in Blood"
  homepage "https://github.com/gambit-agent/gambit"
  # Older versions of Homebrew read "64" out of the address, from arm64.
  version "0.30.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.30.0/gambit-darwin-arm64.gz"
      sha256 "455c6f7cdcb836e313d68db96c4cb27a70f77b0c2ea2bbd3d7b05412c8d272a8"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.30.0/gambit-darwin-x64.gz"
      sha256 "8e881f33ac82b2c20ae6f54206a47d4f84e912c4aa71461d8e502bb28c4a77db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.30.0/gambit-linux-arm64.gz"
      sha256 "2eb6ae34d54262d879a50fcb37e892819b41afb4bd0b46bba534ea968a39af20"
    end
    on_intel do
      url "https://github.com/gambit-agent/gambit/releases/download/v0.30.0/gambit-linux-x64.gz"
      sha256 "8cd2dd0559b7529c813033fd950166575c4717ebd697792585551caa911b81ea"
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
