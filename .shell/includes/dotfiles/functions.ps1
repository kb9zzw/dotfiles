# Dotfiles

# Dotfiles function
Function dotfiles() {
  If ($args[0] -eq "update") {
    git --git-dir=$HOME\.dotfiles --work-tree=$HOME pull origin
  }
  Else {
    git --git-dir=$HOME\.dotfiles --work-tree=$HOME $args
  }
}
