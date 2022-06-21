# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# Source dotfiles settings
if [ -f ~/.dotfiles_settings ]; then
  . ~/.dotfiles_settings
fi

# Source local definitions
if [ -f ~/.bashrc.local ]; then
  . ~/.bashrc.local
fi

# If not running interactively, don't do anything else
[[ $- != *i* ]] && return

# Source profile
if [ -f $HOME/.bash_profile ]; then
  . $HOME/.bash_profile
fi
