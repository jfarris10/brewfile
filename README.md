# brewfile

One-shot setup for a new Mac.

```sh
./setup.sh
```

This installs Homebrew (if needed), everything in the `Brewfile`, then
Claude Code via its native installer (kept separate from Homebrew so its
built-in auto-update keeps working).

If you only want the Homebrew apps, you can still run `brew bundle`.
