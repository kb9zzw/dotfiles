$global:DOTFILES_SRC = "https://gitlab.com/kb9zzw/dotfiles.git"
$global:DOTFILES_BRANCH = "wsl"

Function dotfiles() {
  write-host $args
  git --git-dir=$HOME\.dotfiles --work-tree=$HOME $args
}

Function install() {
  if (!(Test-Path -Path $HOME\.dotfiles)) {
    git clone --bare $global:DOTFILES_SRC --branch $global:DOTFILES_BRANCH $HOME\.dotfiles
    dotfiles config --local core.sparseCheckout true
    dotfiles config --local status.showUntrackedFiles no
    dotfiles sparse-checkout set !/* Documents .powershell .gitignore .gitconfig


    #    $NoSparse = @"
    #"@
    #Write-Output $NoSparse > $HOME\.dotfiles\info\sparse-checkout
    dotfiles checkout -f 
  }
}

install
