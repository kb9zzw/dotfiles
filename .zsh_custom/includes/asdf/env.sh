#!/bin/zsh

# Load .asdf
if [[ -e "$HOME/.asdf/asdf.sh" ]]; then
  . $HOME/.asdf/asdf.sh
fi

# asdf completions
fpath=(${HOME}/.asdf/completions $fpath)
