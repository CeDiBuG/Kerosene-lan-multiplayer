<#
Installs Kerosene Multi into the mods folder of the game's launcher.

  .\install.ps1                                  -> %LOCALAPPDATA%\victory\mods
  .\install.ps1 -Mods "D:\Games\vodka-win64\mods"  -> any other launcher's mods folder

The folder must already hold ViceHook.dll (it comes with Kerosene).  An existing
Multi\settings.ini is kept.  Close the game first: Windows will not replace a
loaded Multi.asi.
#>
param([string]$Mods = (Join-Path $env:LOCALAPPDATA 'victory\mods'))
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path

if (-not (Test-Path (Join-Path $Mods 'ViceHook.dll'))) {
    throw "ViceHook.dll is not in $Mods. Install Kerosene first, or pass -Mods with the right folder."
}
New-Item -ItemType Directory -Force (Join-Path $Mods 'Multi') | Out-Null
Copy-Item (Join-Path $here 'mods\Multi.asi') (Join-Path $Mods 'Multi.asi') -Force
$settings = Join-Path $Mods 'Multi\settings.ini'
if (Test-Path $settings) {
    Write-Host "kept your settings: $settings"
} else {
    Copy-Item (Join-Path $here 'mods\Multi\settings.ini') $settings
}
Write-Host "installed: $Mods\Multi.asi"
Write-Host 'In game: Kerosene menu > Addons > Kerosene Multi > Multiplayer.'
