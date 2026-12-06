# Read-only APN status check. Does not change devices, networks, or files.
# Usage: pwsh -File status-check.ps1 [path-to-device-map.yaml]
# If no path is given, looks for DEVICE_MAP, then device-map.example.yaml
# next to this script.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Fail([string]$Message) {
    Write-Error "FAIL: $Message"
    exit 1
}
function Ok([string]$Message) {
    Write-Output "OK: $Message"
}

$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$map = $null
if ($args.Count -ge 1 -and $args[0]) {
    $map = $args[0]
} elseif ($env:DEVICE_MAP) {
    $map = $env:DEVICE_MAP
} else {
    $map = Join-Path $here 'device-map.example.yaml'
}

if (-not (Test-Path -LiteralPath $map -PathType Leaf)) {
    Fail "device map not found: $map"
}
if ((Get-Item -LiteralPath $map).Length -le 0) {
    Fail "device map is empty: $map"
}

$text = Get-Content -LiteralPath $map -Raw
if ($text -notmatch '(?m)^devices:') {
    Fail "no devices: key in $map"
}
Ok "readable map at $map"

$ids = New-Object System.Collections.Generic.List[string]
$inDev = $false
foreach ($line in (Get-Content -LiteralPath $map)) {
    if ($line -match '^devices:') { $inDev = $true; continue }
    if ($inDev -and $line -match '^[^ \t#]') { break }
    if ($inDev -and $line -match '^\s{2}([A-Za-z0-9_-]+):') {
        $ids.Add($Matches[1]) | Out-Null
    }
}
if ($ids.Count -eq 0) {
    Fail "no device ids found under devices:"
}
Ok "found $($ids.Count) device(s):"
foreach ($id in $ids) {
    Write-Output "  - $id"
}

Ok ("check time: " + [DateTime]::UtcNow.ToString('yyyy-MM-ddTHH:mm:ssZ'))
$item = Get-Item -LiteralPath $map
$drive = $item.PSDrive
if ($drive -and $drive.Free) {
    $freeKb = [int]($drive.Free / 1KB)
    Ok "map filesystem has $freeKb 1K-blocks free"
}

Write-Output "All checks are read-only. This script does not reach other devices."
Write-Output "PASS"
