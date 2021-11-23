#!/bin/bash

DOTFILES=$(dirname "$0")
export PROFILE=${PROFILE:-default}

banner() {
cat <<"EOF"

   __| | ___ | |_ / _(_) | ___  ___ 
  / _` |/ _ \| __| |_| | |/ _ \/ __|
 | (_| | (_) | |_|  _| | |  __/\__ \
  \__,_|\___/ \__|_| |_|_|\___||___/

EOF
}

dotfiles() {
  git --git-dir=$HOME/.dotfiles --work-tree=$HOME $@
}

error_exit() {
  echo $1
  exit ${2:-1}
}

preflight() {
  command -v git > /dev/null || error_exit "ERROR: git not found, install git and try again."
  command -v curl > /dev/null || error_exit "ERROR: curl not found, install curl and try again."
}

backup() {
  echo "Backing up existing files to $HOME/.dotfiles-backup"
  for file in $(dotfiles checkout $DOTFILES_BRANCH 2>&1 | egrep "^\s+" | awk '{print $1}'); do
    mkdir -p $HOME/.dotfiles-backup/$(dirname $file)
    mv -f $HOME/$file $HOME/.dotfiles-backup/$file
  done
}

install() {
  preflight
  if [ ! -d $HOME/.dotfiles ]; then
    mkdir -p $HOME/.dotfiles
    git init --bare $HOME/.dotfiles
    dotfiles remote add origin $DOTFILES_SRC
    dotfiles config --local core.sparseCheckout true
    dotfiles config --local status.showUntrackedFiles no
    cat > $HOME/.dotfiles/info/sparse-checkout <<EOF
/*
!LICENSE
!README.md
!install.sh
!dotfiles.cfg
EOF

    # exclude macosx only config
    if [[ $OSTYPE != darwin* ]]; then
      cat >> $HOME/.dotfiles/info/sparse-checkout << EOF
!Library
!.iterm2
EOF
    fi
  fi
  dotfiles fetch origin $DOTFILES_BRANCH
  backup
  dotfiles checkout $DOTFILES_BRANCH
}

# initialize fuzzy find
init_fzf() {
  if [ $FZF_ENABLED -eq 0 ]; then return 0; fi
  if [ ! -d "$HOME/.fzf" ]; then
    git clone --depth 1 "$FZF_SRC" $HOME/.fzf
    $HOME/.fzf/install --all --no-update-rc
  fi
}

# initialize oh my zsh
init_omz() {
  if [ $OMZ_ENABLED -eq 0 ]; then return 0; fi
  if [ ! -d "$HOME/.oh-my-zsh" ]; then
    export KEEP_ZSHRC="yes"
    export RUNZSH="no"
    sh -c "$(curl -fsSL $OMZ_SRC)"
  fi
}

# initialize asdf
init_asdf() {
  if [ $ASDF_ENABLED -eq 0 ]; then return 0; fi
  if [ ! -d "$HOME/.asdf" ]; then
    git clone $ASDF_SRC $HOME/.asdf --branch $ASDF_BRANCH
  fi

  # install plugins
  source $HOME/.asdf/asdf.sh
  for plugin in $ASDF_PLUGINS; do
    asdf plugin add $plugin
  done
}

# initialze vim
init_vim() {
  if command -v vim &> /dev/null && \
    ! [ -d "$HOME/.vim/bundle/Vundle.vim" ]; then
    vim || [ -d "$HOME/.vim/bundle/Vundle.vim" ]
  fi
}

# initialize vscode
init_vscode() {
  if command -v code &> /dev/null && \
    ! [ -d "$HOME/.vscode/extensions" ]; then
    $HOME/.local/bin/vscode_extensions 
  fi
}

main() {
  if [ -e "config.$PROFILE" ]; then
    source config.$PROFILE
  else
    source config
  fi

  install
  init_fzf
  init_omz
  init_vim
  init_asdf
  init_vscode
  banner
  echo "Installed!"
}

main
