if status is-interactive

  export MYSHELL='fish'
  export MYSHELL_SYMBOL=''

  # activate starship
  starship init fish | source
    # Commands to run in interactive sessions can go here
end
