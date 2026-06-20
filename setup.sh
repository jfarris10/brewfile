#!/usr/bin/env bash
#
# One-shot setup for a new Mac.
# Installs Homebrew (if missing), everything in the Brewfile, then any
# tools that aren't installed via Homebrew.
#
# Usage: ./setup.sh

set -euo pipefail

cd "$(dirname "$0")"

# --- Homebrew ---------------------------------------------------------------
if ! command -v brew >/dev/null 2>&1; then
  echo "==> Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  # Make brew available in this shell session (Apple Silicon vs Intel paths)
  if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  elif [ -x /usr/local/bin/brew ]; then
    eval "$(/usr/local/bin/brew shellenv)"
  fi
fi

# --- Brewfile ---------------------------------------------------------------
echo "==> Installing apps from Brewfile..."
brew bundle --file=./Brewfile

# --- Non-Homebrew installs --------------------------------------------------
# Claude Code: installed via the native installer (not Homebrew) so its
# built-in auto-update works.
if ! command -v claude >/dev/null 2>&1; then
  echo "==> Installing Claude Code..."
  curl -fsSL https://claude.ai/install.sh | bash
else
  echo "==> Claude Code already installed, skipping."
fi

echo "==> Done."
