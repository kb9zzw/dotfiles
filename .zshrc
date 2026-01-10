
# we're zsh
export MYSHELL='zsh'
export MYSHELL_SYMBOL="󰰸"

# Load any local pre-init definitions
if [ -e "$HOME/.zshrc.pre" ]; then
  source $HOME/.zshrc.pre
fi

# Where is omz?
export ZSH="$HOME/.oh-my-zsh"

# No beeps
unsetopt BEEP

# Autoload compinit
autoload -U compinit
compinit -u

# Autoload functions
fpath=($HOME/.shell/functions $fpath)
autoload -U $HOME/.shell/functions/*(:t)

# Load oh-my-zsh
if [ -f "$ZSH/oh-my-zsh.sh" ]; then
  plugins=(
    zsh-autosuggestions
    #fzf
  )
  source $ZSH/oh-my-zsh.sh

  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
fi

# source shell includes
ZSH_INCLUDES=$HOME/.shell/includes
while read -r file; do
  # debug...
  #echo $file
  source "$file"
done < <(find ${ZSH_INCLUDES} -type f | sort)

# Load any post-init definitions
if [ -e "$HOME/.zshrc.post" ]; then
  source $HOME/.zshrc.post
fi
