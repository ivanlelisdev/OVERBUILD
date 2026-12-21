# Run from a checkout with Roblox Studio open, before entering Play.
[CmdletBinding()]
param([string]$StudioDirectory)
$ErrorActionPreference = 'Stop'
if (-not $StudioDirectory) {
    $paths = @(Get-Process -Name RobloxStudioBeta | Select-Object -ExpandProperty Path -Unique)
    if ($paths.Count -ne 1) { throw 'Specify one active Studio installation with -StudioDirectory.' }
    $StudioDirectory = Split-Path -Parent $paths[0]
}
$target = Join-Path $StudioDirectory 'content/sounds/OVERBUILD-Daylight'
if (-not (Test-Path -LiteralPath (Join-Path $StudioDirectory 'RobloxStudioBeta.exe') -PathType Leaf)) {
    throw 'Expected the folder containing RobloxStudioBeta.exe.'
}
$files = foreach ($line in Get-Content -LiteralPath (Join-Path $PSScriptRoot 'SHA256SUMS')) {
    if ($line -notmatch '^([0-9a-f]{64})  ([A-Za-z0-9-]+\.ogg)$') { throw 'Invalid checksum record.' }
    $hash, $name = $Matches[1], $Matches[2]
    $src = Join-Path $PSScriptRoot "OVERBUILD-Daylight/$name"
    $dst = Join-Path $target $name
    if ((Get-FileHash -LiteralPath $src).Hash -ne $hash) { throw "Bad source hash for $name" }
    if ((Test-Path -LiteralPath $dst) -and (Get-FileHash -LiteralPath $dst).Hash -ne $hash) {
        throw "Different local mix at $dst. Back it up and move it aside before installing."
    }
    [pscustomobject]@{Source=$src; Destination=$dst; Hash=$hash}
}
if ($files.Count -ne 5) { throw 'Expected five audio files.' }
if (-not (Test-Path -LiteralPath $target)) { New-Item -ItemType Directory -Path $target | Out-Null }
foreach ($file in $files) {
    if (-not (Test-Path -LiteralPath $file.Destination)) {
        Copy-Item -LiteralPath $file.Source -Destination $file.Destination
    }
    if ((Get-FileHash -LiteralPath $file.Destination).Hash -ne $file.Hash) { throw 'Verification failed.' }
}
Write-Output "Verified five Daylight files in $target"
