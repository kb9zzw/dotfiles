# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

[ -e $HOME/.bash_profile ] && . $HOME/.bash_profile

# starship
if command -v starship > /dev/null 2>&1; then
  eval "$(starship init bash)"
fi

# Include local config, if available
[ -f "$HOME/.bashrc.local" ] && source ~/.bashrc.local
true
