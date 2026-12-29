#!/usr/bin/env bash
# Installs the formula of this folder with Homebrew, as a user would, and tries it.
set -euo pipefail
cd "$(dirname "$0")"
command -v brew >/dev/null || eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_INSTALL_CLEANUP=1
tap=$(brew --repository)/Library/Taps/gambit-agent/homebrew-tap
mkdir -p "$(dirname "$tap")"
rm -rf "$tap"
git clone --quiet . "$tap"
cp Formula/*.rb "$tap/Formula/"
brew style gambit-agent/tap/gambit-agent
# The full name makes Homebrew trust this formula, so nobody has to run brew trust first.
brew install gambit-agent/tap/gambit-agent
# Newer versions of Homebrew call the version redundant, but older ones need it.
brew audit --strict --except=version --formula gambit-agent/tap/gambit-agent
brew test gambit-agent/tap/gambit-agent
"$(brew --prefix)/bin/gambit" --version
