# Tools the dotfiles depend on, for macOS and Linux. Installed by ./install
# (brew bundle). Machine-specific extras belong with that machine's setup.

# Linking the dotfiles (./setup needs Stow 2.4+)
brew "stow"
brew "git"

# Shell (zsh/.zshrc, .aliases)
brew "zsh-completions"
brew "atuin"
brew "zoxide"
brew "direnv"
brew "fzf"
brew "ripgrep"
brew "bat"
brew "eza"
brew "uv"

# Editors and terminal multiplexers
brew "neovim"
brew "tmux"
brew "reattach-to-user-namespace" if OS.mac? # tmux/.tmux.conf copy bindings
brew "herdr"

# Version control and everyday tools
brew "gh"
brew "jj"
brew "jq"
brew "yamllint"
brew "btop" # terminal system monitor

# Language runtimes stay with mise (.ruby-version, python)
brew "mise"

# Cloud tooling
cask "gcloud-cli" if OS.mac?
brew "k9s"

# Containers (local dev: docker-compose for postgres/redis/ES).
# Docker Desktop self-updates (auto_updates), so brew's receipt can drift
# behind the app on disk. Dec 2026: upgrading it under a running app made
# brew and Docker's own delta updater collide over the bundle and left
# Docker.app deleted. Quit Docker Desktop before `brew upgrade` it, or fix a
# broken install with `brew reinstall --cask docker-desktop`.
cask "docker-desktop" if OS.mac?

# Coding agents configured here. On Linux, Claude Code and Codex come from
# their own installers; their casks are macOS-only.
#
# OpenCode comes from the official tap, which tracks each release as it
# ships; homebrew-core's `opencode` is built from source and lags. The two
# formulas conflict (both install an `opencode` binary), so never add core's
# next to this one. Homebrew refuses formulae from untrusted taps: `install`
# runs `brew trust` for this formula before bundling.
tap "anomalyco/tap"
brew "anomalyco/tap/opencode-v2"
cask "claude-code" if OS.mac?
cask "codex" if OS.mac?

# Local LLM inference. Splash serves the Qwen4 GGUF that opencode's
# splash/qwen4 provider uses; auto-started by ~/Library/LaunchAgents
# (config/Library/LaunchAgents/com.incoai.splash.plist).
#
# We serve unsloth/Qwen4-35B-A3B-GGUF:UD-Q8_K_XL. Its per-layer engram
# (per_layer_token_embd.weight) is Q8_0, ~20 GiB — NOT the full BF16
# table (~41 GB): Splash can't load a BF16 engram (swapping one in is
# a llama.cpp --ple trick), and the full-BF16 variant is 105 GiB.
# Splash keeps the Q8_0 table on SSD and holds only a ~336 MiB row
# cache in RAM — don't expect the full table resident in memory.
tap "incoai/tap"
brew "splash"

# Terminal (config/.config/ghostty)
cask "ghostty" if OS.mac?
cask "font-fira-code-nerd-font" if OS.mac?
