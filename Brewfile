# For a full new-Mac setup (Homebrew + this Brewfile + non-brew tools like
# Claude Code), run ./setup.sh instead of `brew bundle` directly.
#
# Kept in sync with the Brewfile in jfarris10/dotfiles (chezmoi).
# Removing a line here doesn't uninstall anything; `brew bundle cleanup` does.

tap "mobile-dev-inc/tap"
tap "steipete/tap"
tap "supabase/tap"

# --- Command-line tools ---
brew "actionlint"                 # GitHub Actions workflow linter
brew "automake"
brew "awscli"
brew "chezmoi"                    # dotfiles sync
brew "cocoapods"
brew "duti"                       # set default apps for file types
brew "exiftool"
brew "ffmpeg"
brew "gh"
brew "gifsicle"
brew "git"
brew "go"
brew "libpq"                      # psql and other Postgres client tools
brew "mas"                        # Mac App Store CLI (needed for the mas lines below)
brew "mkvtoolnix"
brew "mp4v2"
brew "node"
brew "openjdk@17"                 # Android / React Native builds
brew "oxipng"
brew "pngquant"
brew "rclone"
brew "stripe-cli"
brew "wget"
brew "xcodegen"
brew "yarn"
brew "yt-dlp"
brew "mobile-dev-inc/tap/maestro", trusted: true
brew "supabase/tap/supabase", trusted: true

# --- Apps ---
cask "1password", args: { appdir: "/Applications" }
cask "1password-cli"
cask "android-platform-tools"
cask "ardia"
cask "backblaze", args: { appdir: "/Applications" }
cask "bambu-studio"
cask "bartender"
cask "caffeine"
cask "chatgpt"
cask "claude"
cask "cleanshot"
cask "steipete/tap/codexbar", trusted: true
cask "cursor"
cask "daisydisk"
cask "discord", args: { appdir: "/Applications" }
cask "docker-desktop", args: { appdir: "/Applications" }
cask "figma", args: { appdir: "/Applications" }
cask "focusrite-control", args: { appdir: "/Applications" }
cask "gcloud-cli"
cask "google-chrome", args: { appdir: "/Applications" }
cask "granola"
cask "istat-menus", args: { appdir: "/Applications" }
cask "linear"
cask "raycast"
cask "rex-app"
cask "screen-studio"
cask "slack", args: { appdir: "/Applications" }
cask "spotify", args: { appdir: "/Applications" }
cask "tailscale-app"
cask "thebrowsercompany-dia"
cask "visual-studio-code", args: { appdir: "/Applications" }
cask "vlc", args: { appdir: "/Applications" }
cask "whatsapp"
cask "wispr-flow"
cask "zoom", args: { appdir: "/Applications" }

# --- Mac App Store ---
mas "BetterSnapTool", id: 417375580
mas "Final Cut Pro", id: 424389933
mas "Paprika Recipe Manager 3", id: 1303222628
mas "Parcel", id: 639968404
mas "Xcode", id: 497799835
