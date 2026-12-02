# Login shells on macOS run path_helper (/etc/zprofile) after .zshenv, which
# moves system directories ahead of Homebrew. Put personal bins and Homebrew
# back in front; typeset -U drops the later duplicates.
typeset -U path
path=($HOME/bin $HOME/.local/bin ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/bin} ${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/sbin} $path)

[[ -h $HOME/bin/z.sh ]] && source $HOME/bin/z.sh

SSH_KEY_FILE=$HOME/.ssh/id_rsa
if [[ -a SSH_KEY_FILE && -z $(ssh-add -L | grep $SSH_KEY_FILE) ]]
then
  ssh-add $SSH_KEY_FILE
fi

fpath=($HOME/.zsh/site-functions $fpath)

setopt PROMPTSUBST
autoload -Uz myprompt_init
myprompt_init

setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY

set -o vi

# Autoload compinit for autocompletion
autoload -Uz compinit

if [[ -n "$HOMEBREW_PREFIX" && -d $HOMEBREW_PREFIX/share/zsh-completions ]]
then
  fpath=($HOME/.zsh/site-functions $HOMEBREW_PREFIX/share/zsh-completions $fpath)
fi

if [[ -n ${HOME}/.zcompdump(#qN.mh+24) ]]
then
  compinit
else
  compinit -C
fi

# enabling recursive search
# ref: http://chneukirchen.org/blog/archive/2013/03/10-fresh-zsh-tricks-you-may-not-know.html
autoload -Uz narrow-to-region
function _history-incremental-preserving-pattern-search-backward
{
  local state
  MARK=CURSOR
  narrow-to-region -p "$LBUFFER${BUFFER:+>>}" -P "${BUFFER:+<<}$RBUFFER" -S state
  zle end-of-history
  zle history-incremental-pattern-search-backward
  narrow-to-region -R state
}
zle -N _history-incremental-preserving-pattern-search-backward
bindkey "^R" _history-incremental-preserving-pattern-search-backward
bindkey -M isearch "^R" history-incremental-pattern-search-backward
bindkey "^S" history-incremental-pattern-search-forward

# vi keymap (from $EDITOR) binds backspace to vi-backward-delete-char, which
# won't delete past where insert mode began. Restore normal backspace.
bindkey '^?' backward-delete-char
bindkey '^H' backward-delete-char

. ~/.aliases

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# atuin
eval "$(atuin init zsh --disable-up-arrow)"

# zoxide
eval "$(zoxide init zsh)"

# direnv
eval "$(direnv hook zsh)"

# Rex puts its own bin directory first on PATH for the shells it opens;
# keep it ahead of the PATH entries set above.
if [[ -n "$REX_BIN_DIR" ]]; then
  export PATH="$REX_BIN_DIR:$PATH"
fi

[ -f ~/.zshrc.local ] && source ~/.zshrc.local

# bun completions
[ -s "/Users/kurt/.bun/_bun" ] && source "/Users/kurt/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
