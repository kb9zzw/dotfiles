# Powershell profile

$PWSH_INCLUDES=@("$HOME\.powershell")

Foreach ($file in $PWSH_INCLUDES) {
  . $file
}
