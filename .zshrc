export ZSH="$HOME/.oh-my-zsh"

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
fpath=($HOME/.shell/functions $fpath)
autoload -U $HOME/.shell/functions/*(:t)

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
ZSH_INCLUDES=$HOME/.shell/includes
while read -r file; do
  source "$file"
done < <(find ${ZSH_INCLUDES} -type f)

# Starship
if (( $+commands[starship] )); then
  eval "$(starship init zsh)"
fi


if [ -e /home/kb9zzw/.nix-profile/etc/profile.d/nix.sh ]; then . /home/kb9zzw/.nix-profile/etc/profile.d/nix.sh; fi # added by Nix installer
