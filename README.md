# brewfile

One-shot setup for a new Mac.

```sh
./setup.sh
```

This installs Homebrew (if needed), then everything in the Brewfile, then
Claude Code via its native installer (kept separate from Homebrew so its
built-in auto-update keeps working).

The Brewfile itself lives in the private
[jfarris10/dotfiles](https://github.com/jfarris10/dotfiles) repo, so there's
one list to maintain. `setup.sh` uses the local chezmoi copy if dotfiles are
already set up; otherwise it installs the GitHub CLI, asks you to log in, and
downloads the Brewfile.

To edit the app list, change `Brewfile` in the dotfiles repo
(`chezmoi cd`, edit, commit, push).
