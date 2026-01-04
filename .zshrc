export ZSH="$HOME/.oh-my-zsh"

# we're zsh
export MYSHELL='zsh'
export MYSHELL_SYMBOL="󰰸"

# dotfiles settings
if [ -f "$HOME/.dotfiles_settings" ]; then
  source "$HOME/.dotfiles_settings"
fi
export DOTFILES_PROFILE=${DOTFILES_PROFILE:-default}

export LC_CTYPE=en_US.UTF-8
export LC_ALL=en_US.UTF-8
if [ -e "/usr/lib/locale/locale-archive" ]; then
  export LOCALE_ARCHIVE=/usr/lib/locale/locale-archive
fi

# Workspaces
export WORKSPACE=$HOME/work

# No beeps
unsetopt BEEP

# Autoload compinit
autoload -U compinit
compinit -u

# function path
fpath=($HOME/.shell/functions $fpath)
autoload -U $HOME/.shell/functions/*(:t)

# Include local definitions, if available
for profile in $DOTFILES_PROFILE local; do
  if [ -f "$HOME/.zshrc.$profile" ]; then
    source "$HOME/.zshrc.$profile"
  fi
done

# Load oh-my-zsh
if [ -f "$ZSH/oh-my-zsh.sh" ]; then
  plugins=(
    zsh-autosuggestions
    fzf
  )
  source $ZSH/oh-my-zsh.sh

  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
fi

# Load mise
if [[ -e "$HOME/.local/bin/mise" ]]; then
  eval "$(~/.local/bin/mise activate zsh)"
fi

# source shell includes
ZSH_INCLUDES=$HOME/.shell/includes
while read -r file; do
  source "$file"
done < <(find ${ZSH_INCLUDES} -type f)
