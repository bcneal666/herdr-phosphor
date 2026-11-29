# Install the phosphor look into ~/.config/herdr-app (or $env:HERDR_APP_HOME).
$ErrorActionPreference = 'Stop'
$Here = $PSScriptRoot
$Dest = if ($env:HERDR_APP_HOME) { $env:HERDR_APP_HOME } else { Join-Path $HOME '.config\herdr-app' }
New-Item -ItemType Directory -Force -Path $Dest | Out-Null
$Keys = Join-Path $Dest 'keys.json'
if (Test-Path $Keys) {
    $stamp = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
    Copy-Item $Keys "$Keys.bak-$stamp"
}
foreach ($d in 'themes', 'layouts', 'backgrounds', 'icons-green', 'mods') {
    $target = Join-Path $Dest $d
    New-Item -ItemType Directory -Force -Path $target | Out-Null
    Copy-Item (Join-Path $Here "$d\*") $target -Recurse -Force
}
Copy-Item (Join-Path $Here 'programs.json'), (Join-Path $Here 'keys.json') $Dest -Force
Write-Host "Installed to $Dest. Select the 'phosphor' layout (ctrl-shift-l) in Herdr."
