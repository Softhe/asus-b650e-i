[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$File,
    [Parameter(Mandatory = $true)][string]$ChecksumFile
)

$ErrorActionPreference = 'Stop'
$resolvedFile = (Resolve-Path -LiteralPath $File).Path
$resolvedChecksums = (Resolve-Path -LiteralPath $ChecksumFile).Path
$name = [System.IO.Path]::GetFileName($resolvedFile)
$line = Get-Content -LiteralPath $resolvedChecksums |
    Where-Object { $_ -match ('^[0-9A-Fa-f]{64}\s+\*?' + [regex]::Escape($name) + '$') } |
    Select-Object -First 1

if (-not $line) {
    throw "No checksum entry found for $name"
}

$expected = ($line -split '\s+', 2)[0].ToUpperInvariant()
$actual = (Get-FileHash -LiteralPath $resolvedFile -Algorithm SHA256).Hash.ToUpperInvariant()

if ($actual -ne $expected) {
    throw "Checksum mismatch for $name`nExpected: $expected`nActual:   $actual"
}

Write-Output "OK: $name"
Write-Output "SHA-256: $actual"

