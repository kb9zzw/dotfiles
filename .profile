#
# .profile - Bourne Shell startup script for login shells
#
# see also sh(1), environ(7).
#

# set PATH
PATH=$HOME/.local/bin:$HOME/bin:/usr/local/bin:$PATH
export PATH

# set ENV to a file invoked each time sh is started for interactive use
ENV=$HOME/.shrc
export ENV

# set shell
MYSHELL="sh"
export MYSHELL
MYSHELL_SYMBOL="sh"
export MYSHELL_SYMBOL
