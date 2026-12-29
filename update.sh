#!/usr/bin/env bash
# Writes Formula/gambit-agent.rb for a release of Gambit: ./update.sh [VERSION], the latest one without it.
set -euo pipefail
cd "$(dirname "$0")"
releases=https://github.com/gambit-agent/gambit/releases
version=${1:-$(curl -fsSL "$releases/latest/download/manifest.json" | sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' | head -1)}
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Not a full release: $version" >&2; exit 1; }
sums=$(curl -fsSL "$releases/download/v$version/SHA256SUMS")
sum() {
  local found
  found=$(awk -v name="gambit-$1.gz" '{ sub(/^\*/, "", $2) } $2 == name { print $1 }' <<<"$sums")
  [[ $found =~ ^[0-9a-f]{64}$ ]] || { echo "No checksum for $1" >&2; exit 1; }
  echo "$found"
}
darwin_arm64=$(sum darwin-arm64) darwin_x64=$(sum darwin-x64) linux_arm64=$(sum linux-arm64) linux_x64=$(sum linux-x64)
cat >Formula/gambit-agent.rb <<EOF
# Written by update.sh. Change it there.
class GambitAgent < Formula
  desc "Fast coding agent for the terminal, written in Blood"
  homepage "https://github.com/gambit-agent/gambit"
  # Older versions of Homebrew read "64" out of the address, from arm64.
  version "$version"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "$releases/download/v$version/gambit-darwin-arm64.gz"
      sha256 "$darwin_arm64"
    end
    on_intel do
      url "$releases/download/v$version/gambit-darwin-x64.gz"
      sha256 "$darwin_x64"
    end
  end

  on_linux do
    on_arm do
      url "$releases/download/v$version/gambit-linux-arm64.gz"
      sha256 "$linux_arm64"
    end
    on_intel do
      url "$releases/download/v$version/gambit-linux-x64.gz"
      sha256 "$linux_x64"
    end
  end

  conflicts_with "gambit", because: "both install a \`gambit\` command"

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
EOF
echo "$version"
