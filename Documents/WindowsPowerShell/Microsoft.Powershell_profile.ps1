# Activate Starship
Invoke-Expression (&starship init powershell)

$env:MYSHELL = "powershell"
$env:MYSHELL_SYMBOL = ""


# Mise
$shimPath = "$env:USERPROFILE\AppData\Local\mise\shims"
$currentPath = [Environment]::GetEnvironmentVariable('Path', 'User')
$newPath = $shimPath + ";" + $currentPath
[Environment]::SetEnvironmentVariable('Path', $newPath, 'User')