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

# Containers (local dev: docker-compose for postgres/redis/ES)
cask "docker-desktop" if OS.mac?

# Coding agents configured here. On Linux, Claude Code and Codex come from
# their own installers; their casks are macOS-only.
brew "opencode"
cask "claude-code" if OS.mac?
cask "codex" if OS.mac?

# Local LLM inference. Splash serves the Qwen4 GGUF that opencode's
# splash/qwen4 provider uses; auto-started by ~/Library/LaunchAgents
# (config/Library/LaunchAgents/com.incoai.splash.plist).
tap "incoai/tap"
brew "splash"

# Terminal (config/.config/ghostty)
cask "ghostty" if OS.mac?
cask "font-fira-code-nerd-font" if OS.mac?
