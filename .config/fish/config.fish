if status is-interactive
  export MYSHELL='fish'
  export MYSHELL_SYMBOL=''

  # activate starship
  starship init fish | source
end
