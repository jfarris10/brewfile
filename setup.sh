#!/usr/bin/env bash
#
# One-shot setup for a new Mac.
# Installs Homebrew (if missing), everything in the Brewfile kept in the
# private jfarris10/dotfiles repo, then tools that aren't installed via
# Homebrew.
#
# Usage: ./setup.sh

set -euo pipefail

BREWFILE_REPO="jfarris10/dotfiles"
BREWFILE_PATH="Brewfile"

# --- Homebrew ---------------------------------------------------------------
if ! command -v brew >/dev/null 2>&1; then
  echo "==> Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# Make brew available in this shell session (Apple Silicon vs Intel paths)
if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /usr/local/bin/brew ]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# --- Brewfile ---------------------------------------------------------------
# Prefer the local chezmoi checkout if dotfiles are already set up; otherwise
# download the Brewfile from the private dotfiles repo with the GitHub CLI.
brewfile=""
if command -v chezmoi >/dev/null 2>&1 && [ -f "$(chezmoi source-path 2>/dev/null)/$BREWFILE_PATH" ]; then
  brewfile="$(chezmoi source-path)/$BREWFILE_PATH"
  echo "==> Using Brewfile from local dotfiles: $brewfile"
else
  if ! command -v gh >/dev/null 2>&1; then
    echo "==> Installing GitHub CLI..."
    brew install gh
  fi
  if ! gh auth status >/dev/null 2>&1; then
    echo "==> Log in to GitHub (needed to read the private dotfiles repo)..."
    gh auth login --hostname github.com --git-protocol https --web
  fi
  brewfile="$(mktemp -t Brewfile)"
  trap 'rm -f "$brewfile"' EXIT
  echo "==> Downloading Brewfile from $BREWFILE_REPO..."
  gh api "repos/$BREWFILE_REPO/contents/$BREWFILE_PATH" \
    -H "Accept: application/vnd.github.raw" > "$brewfile"
fi

echo "==> Installing apps from Brewfile..."
brew bundle --file="$brewfile"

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
echo "    To sync dotfiles too: chezmoi init --apply $BREWFILE_REPO"
