#!/bin/env bash

# preferred shell

if [ -n "$PREFERRED_SHELL" ] && [ -x "$PREFERRED_SHELL" ]; then
   exec $PREFERRED_SHELL -l
fi

#case $- in
#  *i*)
#    # Interactive session
#    # Try switching to zsh
#    zsh=$(command -v zsh)
#    if [ "$USE_PREFERRED_SHELL" ] && [ -z "$ZSH_VERSION" ] && [ -x "$zsh" ] ; then
#        exec $zsh -l
#    fi
#esac

# Load mise
if [[ -e "$HOME/.local/bin/mise" ]]; then
  eval "$(~/.local/bin/mise activate bash)"
fi


# Include bash config
BASH_INCLUDES=~/.shell/includes
while read -r file; do
  source "$file"
done < <(find ${BASH_INCLUDES} -type f)

# Source local definitions, if available
for profile in $DOTFILES_PROFILE local; do
  if [ -f "$HOME/.bash_profile.$profile" ]; then
    . $HOME/.bash_profile.$profile
  fi
done
