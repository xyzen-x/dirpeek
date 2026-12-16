# Install dirpeek (a single Python 3 script) to %LOCALAPPDATA%\dirpeek\bin and add it to your user PATH.
# Usage: .\install.ps1 [-Uninstall]
param([switch]$Uninstall)
$ErrorActionPreference = 'Stop'

$bin = Join-Path $env:LOCALAPPDATA 'dirpeek\bin'
$url = 'https://github.com/xyzen-x/dirpeek/releases/latest/download/dirpeek'

function Set-UserPath([string[]]$entries) {
    [Environment]::SetEnvironmentVariable('Path', ($entries -join ';'), 'User')
}
$entries = @(([Environment]::GetEnvironmentVariable('Path', 'User') -split ';') | Where-Object { $_ })

if ($Uninstall) {
    Remove-Item (Join-Path $env:LOCALAPPDATA 'dirpeek') -Recurse -Force -ErrorAction SilentlyContinue
    Set-UserPath ($entries | Where-Object { $_ -ne $bin })
    Write-Host "Removed dirpeek"
    return
}

$py = Get-Command python -ErrorAction SilentlyContinue
if (-not $py) { $py = Get-Command py -ErrorAction SilentlyContinue }
if (-not $py) { throw 'dirpeek needs Python 3 (https://www.python.org/downloads/)' }

New-Item -ItemType Directory -Force $bin | Out-Null
$src = if ($PSScriptRoot) { Join-Path $PSScriptRoot 'dirpeek' } else { '' }
if ($src -and (Test-Path $src)) { Copy-Item $src "$bin\dirpeek.py" -Force }
else { Invoke-WebRequest $url -OutFile "$bin\dirpeek.py" }
Set-Content "$bin\dirpeek.cmd" "@echo off`r`n`"$($py.Source)`" `"%~dp0dirpeek.py`" %*"

if ($entries -notcontains $bin) {
    Set-UserPath ($entries + $bin)
    Write-Host "Added $bin to your user PATH (open a new terminal)."
}
Write-Host "Installed $bin\dirpeek.cmd"
