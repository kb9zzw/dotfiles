#
# .profile - Bourne Shell startup script for login shells
#
# see also sh(1), environ(7).
#

case $- in
  *i*)
    # Interactive session,  Try switching to zsh
    if [ -z "$ZSH_VERSION" ]; then # check if already zsh
      my_shell=$(command -v zsh)
      if [ -x "$my_shell" ]; then
        SHELL="$my_shell"
        export SHELL
        exec "$my_shell" -l
      fi
    fi
esac

