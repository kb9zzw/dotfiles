# .bashrc

# we're bash
export MYSHELL='bash'
export MYSHELL_SYMBOL="󰯮"

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# Source any local pre-init definitions
if [ -f $HOME/.bashrc.pre ]; then
  . $HOME/.bashrc.pre
fi

# If running interactively, load .bash_profile
case $- in
  *i*)
    # Source bash_profile
    if [ -f $HOME/.bash_profile ]; then
      . $HOME/.bash_profile
    fi
esac

# Source any local post-init definitions
if [ -f $HOME/.bashrc.post ]; then
  . $HOME/.bashrc.post
fi
