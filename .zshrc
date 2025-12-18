export ZSH="$HOME/.oh-my-zsh"
export ZSH_CUSTOM=$HOME/.shell

# dotfiles settings
if [ -f "$HOME/.dotfiles_settings" ]; then
  source "$HOME/.dotfiles_settings"
fi
export DOTFILES_PROFILE=${DOTFILES_PROFILE:-default}

# Theme
ZSH_THEME="kb9zzw"

# Workspaces
export WORKSPACE=$HOME/work

# No beeps
unsetopt BEEP

# Autoload compinit
autoload -U compinit
compinit -u

# function path
fpath=($ZSH_CUSTOM/functions $fpath)
autoload -U $ZSH_CUSTOM/functions/*(:t)

# Include local definitions, if available
for profile in $DOTFILES_PROFILE local; do
  if [ -f "$HOME/.zshrc.$profile" ]; then
    source "$HOME/.zshrc.$profile"
  fi
done

# mise
if (( $+commands[mise] )); then
  eval "$(mise activate zsh)"
fi

# Load oh-my-zsh
if [ -f "$ZSH/oh-my-zsh.sh" ]; then
  plugins=(
    git
    zsh-autosuggestions
    virtualenv
    fzf
    mise
  )
  source $ZSH/oh-my-zsh.sh

  ZSH_AUTOSUGGEST_STRATEGY=(history completion)
fi

# source shell includes
ZSH_INCLUDES=$ZSH_CUSTOM/includes
while read -r file; do
  source "$file"
done < <(find ${ZSH_INCLUDES} -type f)

# Starship
if (( $+commands[starship] )); then
  eval "$(starship init zsh)"
fi

