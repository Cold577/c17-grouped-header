[CmdletBinding()]
param(
    [string]$Python = "python"
)

$ErrorActionPreference = "Stop"
$repo = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$plugin = Join-Path $repo "plugins\local.c17.grouped-header"
$pack = Join-Path $repo "vendor\c17-spec\pack.py"
$release = Get-Content -Raw -LiteralPath (Join-Path $repo "release.json") | ConvertFrom-Json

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

Invoke-Checked $Python @(
    $pack, "publish", $plugin,
    "--repository", $repo
)
Invoke-Checked $Python @($pack, "catalog", (Join-Path $repo "index.json"))
$artifact = Join-Path $repo ("packages\" + $release.artifact)
Invoke-Checked $Python @($pack, "inspect", $artifact)

Write-Host "Catalog ready: index.json"
Write-Host "Package: packages/$($release.artifact)"
