#
# .profile - Bourne Shell startup script for login shells
#
# see also sh(1), environ(7).
#

# set PATH
PATH=$HOME/.local/bin:$HOME/bin:/usr/local/bin:$PATH
export PATH

# when bourne shell, set ENV to a file invoked each time sh is started for interactive use
if [ "$SHELL" -eq '/bin/sh' ]; then
  ENV=$HOME/.shrc
  export ENV
fi
