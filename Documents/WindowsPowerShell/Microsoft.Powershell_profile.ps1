# Powershell profile

# Dotfiles function
Function dotfiles() {
  git --git-dir=$HOME\.dotfiles --work-tree=$HOME $args
}
