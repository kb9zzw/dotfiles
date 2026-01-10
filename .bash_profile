#!/bin/env bash

# we're bash
export MYSHELL='bash'
export MYSHELL_SYMBOL="󰯮"

# Include bash config
BASH_INCLUDES=~/.shell/includes
while read -r file; do
  source "$file"
done < <(find ${BASH_INCLUDES} -type f | sort)
