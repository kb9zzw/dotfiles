#!/bin/env bash

# Don't initialize anaconda
export INIT_CONDA=false

# Include bash config
BASH_INCLUDES=~/.shell/includes
while read -r file; do
  source "$file"
done < <(find ${BASH_INCLUDES} -type f)

# Include local config, if available
[ -f "$HOME/.bash_profile.local" ] && source ~/.bash_profile.local
true
