# Install dirpeek to %LOCALAPPDATA%\dirpeek and add it to your user PATH.
$ErrorActionPreference = 'Stop'
$dir = Join-Path $env:LOCALAPPDATA 'dirpeek'
$url = 'https://raw.githubusercontent.com/xyzen-x/dirpeek/main/dirpeek'

$py = Get-Command python -ErrorAction SilentlyContinue
if (-not $py) { $py = Get-Command py -ErrorAction SilentlyContinue }
if (-not $py) { throw 'dirpeek needs Python 3 (https://www.python.org/downloads/)' }

New-Item -ItemType Directory -Force $dir | Out-Null
$src = Join-Path $PSScriptRoot 'dirpeek'
if ($PSScriptRoot -and (Test-Path $src)) { Copy-Item $src "$dir\dirpeek.py" -Force }
else { Invoke-WebRequest $url -OutFile "$dir\dirpeek.py" }

Set-Content "$dir\dirpeek.cmd" "@echo off`r`n`"$($py.Source)`" `"%~dp0dirpeek.py`" %*"

$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if (($userPath -split ';') -notcontains $dir) {
    [Environment]::SetEnvironmentVariable('Path', "$userPath;$dir", 'User')
    Write-Host "Added $dir to your user PATH (open a new terminal)."
}
Write-Host "Installed $dir\dirpeek.cmd"
