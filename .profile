#!/bin/sh

# preferred shell

case $- in
  *i*)
    # Interactive session,  Try switching to zsh
    if [ -z "$ZSH" ]; then #we're already zsh
      zsh=$(command -v zsh)
      if [ -x "$zsh" ]; then
        export SHELL="$zsh"
        exec "$zsh -l"
      fi
    fi

    # else try bash
    if [ -z "$BASH" ]; then #we're already bash
      bash=$(command -v bash)
      if [ -x "$bash" ]; then
        export SHELL="$bash"
        exec "$bash -l"
      fi
    fi
    ;;
esac

