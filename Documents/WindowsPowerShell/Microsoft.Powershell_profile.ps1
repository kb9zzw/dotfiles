# Powershell profile

$PWSH_INCLUDES="$HOME\.shell"

# include powershell files
Get-ChildItem -Path $PWSH_INCLUDES -Recurse -Filter "*.ps1" |
  ForEach-Object {
    Write-Object $_.FullName
    . $_.FullName
  }
