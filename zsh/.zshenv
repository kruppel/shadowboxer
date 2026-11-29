# Homebrew (macOS or Linux), for every shell including non-interactive ones.
# Child shells inherit HOMEBREW_PREFIX and skip this.
if [[ -z "$HOMEBREW_PREFIX" ]]; then
  for brew_bin in /opt/homebrew/bin/brew /home/linuxbrew/.linuxbrew/bin/brew /usr/local/bin/brew; do
    if [[ -x $brew_bin ]]; then
      eval "$($brew_bin shellenv)"
      break
    fi
  done
  unset brew_bin
fi

export EDITOR='nvim'
export VISUAL='nvim'
export PAGER='less'

if [[ -z "$LANG" ]]; then
  export LANG='en_US.UTF-8'
fi

export LC_ALL='en_US.UTF-8'

export HISTFILE=~/.zsh/history
export SAVEHIST=1000
export HISTSIZE=1000

export FZF_DEFAULT_COMMAND='rg --files --follow'
export MANPATH=$HOME/man:$MANPATH
export N_PREFIX=$HOME
export GOPATH=$HOME/.go
export _Z_NO_RESOLVE_SYMLINKS=1

export XDG_CONFIG_HOME=$HOME/.config

[ -f "$HOME/.zshenv.local" ] && source "$HOME/.zshenv.local"
