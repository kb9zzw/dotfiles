#!/bin/zsh

# Upgrade fzf
function upgrade_fzf() {
  cd ~/.fzf && git pull && ./install --all --no-update-rc
  [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
}

export FZF_DEFAULT_OPTS="--height 40% --reverse"

# Load fzf
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

