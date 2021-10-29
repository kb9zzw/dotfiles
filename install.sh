#!/bin/bash

PROFILE=${PROFILE:-default}
DOTFILES=$(dirname "$0")
DOTFILES_LOCAL_SRC=${DOTFILES_SRC:-https://gitlab.com/kb9zzw/dotfiles.git}
DOTFILES_LOCAL_BRANCH=${DOTFILES_BRANCH:-master}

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
  for file in $(dotfiles checkout $DOTFILES_LOCAL_BRANCH 2>&1 | egrep "^\s+" | awk '{print $1}'); do
    mkdir -p $HOME/.dotfiles-backup/$(dirname $file)
    mv -f $HOME/$file $HOME/.dotfiles-backup/$file
  done
}

install() {
  preflight
  if [ ! -d $HOME/.dotfiles ]; then
    mkdir -p $HOME/.dotfiles
    git init --bare $HOME/.dotfiles
    dotfiles remote add origin $DOTFILES_LOCAL_SRC
    dotfiles config --local core.sparseCheckout true
    dotfiles config --local status.showUntrackedFiles no
    cat > $HOME/.dotfiles/info/sparse-checkout <<EOF
/*
!LICENSE
!README.md
!install.sh
EOF

    # exclude macosx only config
    if [[ $OSTYPE != darwin* ]]; then
      cat >> $HOME/.dotfiles/info/sparse-checkout << EOF
!Library
!.iterm2
EOF
    fi
  fi
  dotfiles fetch origin $DOTFILES_LOCAL_BRANCH
  backup
  dotfiles checkout $DOTFILES_LOCAL_BRANCH
}

# initialize fzf
init_fzf() {
  FZF_SRC="${FZF_SRC:-https://github.com/junegunn/fzf.git}"

  if [ ! -d "$HOME/.fzf" ]; then
    git clone --depth 1 "$FZF_SRC" $HOME/.fzf
    $HOME/.fzf/install --all --no-update-rc
  fi
}

init_oh_my_zsh() {
  OMZ_SRC=${OMZ_SRC:-https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh}
  if [ ! -d "$HOME/.oh-my-zsh" ]; then
    export KEEP_ZSHRC="yes"
    export RUNZSH="no"
    sh -c "$(curl -fsSL $OMZ_SRC)"
  fi
}

init_asdf() {
  ASDF_SRC=${ASDF_SRC:-https://github.com/asdf-vm/asdf.git}
  ASDF_BRANCH=${ASDF_BRANCH:-master}
  if [ ! -d "$HOME/.asdf" ]; then
    git clone $ASDF_SRC $HOME/.asdf --branch $ASDF_BRANCH
  fi

  # install plugins
  source $HOME/.asdf/asdf.sh
  for plugin in $(cat $HOME/.asdf.plugins.$PROFILE); do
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

install

# Post-processing
init_fzf
init_oh_my_zsh
init_vim
init_asdf
init_vscode

banner
echo "Installed!"
