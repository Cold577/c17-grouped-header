[CmdletBinding()]
param(
    [string]$Python = "python",
    [switch]$BuildCatalog
)

$ErrorActionPreference = "Stop"
$repo = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$plugin = Join-Path $repo "plugins\local.c17.grouped-header"
$pack = Join-Path $repo "vendor\c17-spec\pack.py"
$release = Get-Content -Raw -LiteralPath (Join-Path $repo "release.json") | ConvertFrom-Json
$manifest = Get-Content -Raw -LiteralPath (Join-Path $plugin "plugin.json") | ConvertFrom-Json

function Invoke-Checked {
    param(
        [string]$FilePath,
        [string[]]$ArgumentList
    )
    & $FilePath @ArgumentList
    if ($LASTEXITCODE -ne 0) {
        throw "Command failed ($LASTEXITCODE): $FilePath $($ArgumentList -join ' ')"
    }
}

foreach ($pair in @(
    @("id", $release.id, $manifest.id),
    @("version", $release.version, $manifest.version),
    @("versionCode", $release.versionCode, $manifest.versionCode)
)) {
    if ($pair[1] -ne $pair[2]) {
        throw "release.json $($pair[0]) does not match plugin.json."
    }
}

$dexPath = Join-Path $plugin $release.dex
$dexHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $dexPath).Hash
if ($dexHash -ne $release.dexSha256) {
    throw "classes.dex hash mismatch: expected $($release.dexSha256), got $dexHash"
}

Invoke-Checked "node" @("--check", (Join-Path $plugin "main.js"))
Invoke-Checked "node" @("--check", (Join-Path $plugin "runtime.js"))
Invoke-Checked $Python @($pack, "standard", $plugin)

$tempDist = Join-Path $repo "build\verify-dist"
if (Test-Path -LiteralPath $tempDist) {
    Remove-Item -LiteralPath $tempDist -Recurse -Force
}
Invoke-Checked $Python @($pack, "build", $plugin, "--out", $tempDist)
$artifact = Join-Path $tempDist $release.artifact
Invoke-Checked $Python @($pack, "inspect", $artifact)

$zipHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $artifact).Hash.ToLowerInvariant()
$sumFile = "$artifact.sha256"
$sumLine = (Get-Content -Raw -LiteralPath $sumFile).Trim()
if ($sumLine -ne "$zipHash  $($release.artifact)") {
    throw "Generated SHA256 file does not match artifact."
}

$indexPath = Join-Path $repo "index.json"
if (Test-Path -LiteralPath $indexPath) {
    Invoke-Checked $Python @($pack, "catalog", $indexPath)
    $index = Get-Content -Raw -LiteralPath $indexPath | ConvertFrom-Json
    $entry = @($index.plugins | Where-Object { $_.id -eq $release.id })
    if ($entry.Count -ne 1) {
        throw "index.json must contain exactly one entry for $($release.id)."
    }
    $entry = $entry[0]
    if ($entry.version -ne $release.version -or $entry.versionCode -ne $release.versionCode) {
        throw "index.json version does not match release.json."
    }
    if ($entry.sha256 -ne $zipHash -or $entry.size -ne (Get-Item -LiteralPath $artifact).Length) {
        throw "index.json size or SHA256 does not match generated artifact."
    }
}

if ($BuildCatalog) {
    $catalog = Join-Path $repo "build\catalog"
    if (Test-Path -LiteralPath $catalog) {
        Remove-Item -LiteralPath $catalog -Recurse -Force
    }
    New-Item -ItemType Directory -Force -Path (Join-Path $catalog "packages") | Out-Null
    Copy-Item -LiteralPath $artifact -Destination (Join-Path $catalog "packages")
    Invoke-Checked $Python @($pack, "catalog", $indexPath)
}

Write-Host "Verification passed: $($release.id) $($release.version) / $($release.versionCode)"
Write-Host "DEX SHA256: $dexHash"
Write-Host "ZIP SHA256: $zipHash"
