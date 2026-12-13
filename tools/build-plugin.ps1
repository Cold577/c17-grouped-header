[CmdletBinding()]
param(
    [switch]$RebuildDex,
    [string]$Python = "python"
)

$ErrorActionPreference = "Stop"
$repo = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$plugin = Join-Path $repo "plugins\local.c17.grouped-header"
$source = Join-Path $repo "source\smali"
$dist = Join-Path $repo "dist"
$build = Join-Path $repo "build"
$pack = Join-Path $repo "vendor\c17-spec\pack.py"
$dex = Join-Path $plugin "classes.dex"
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

if ($RebuildDex) {
    if (-not $env:JAVA_HOME) {
        throw "RebuildDex requires JAVA_HOME."
    }
    if (-not $env:REA_JADX_MCP_JAR) {
        throw "RebuildDex requires REA_JADX_MCP_JAR (contains smali and baksmali)."
    }
    if (-not (Test-Path -LiteralPath (Join-Path $source "local\c17\groupedheader"))) {
        throw "Missing smali source: $source"
    }
    New-Item -ItemType Directory -Force -Path $build | Out-Null
    $generatedDex = Join-Path $build "classes.dex"
    Remove-Item -LiteralPath $generatedDex -Force -ErrorAction SilentlyContinue
    Write-Host "Rebuilding classes.dex from source/smali ..."
    Invoke-Checked (Join-Path $env:JAVA_HOME "bin\java.exe") @(
        "-cp", $env:REA_JADX_MCP_JAR,
        (Join-Path $repo "tools\DexTool.java"),
        "asm", $source, $generatedDex
    )
    $generatedHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $generatedDex).Hash
    if ($generatedHash -ne $release.dexSha256) {
        throw "Rebuilt classes.dex hash mismatch: expected $($release.dexSha256), got $generatedHash. The committed DEX was left unchanged."
    }
    Copy-Item -LiteralPath $generatedDex -Destination $dex -Force
}

$manifest = Get-Content -Raw -LiteralPath (Join-Path $plugin "plugin.json") | ConvertFrom-Json
if ($manifest.id -ne $release.id -or $manifest.version -ne $release.version -or
    $manifest.versionCode -ne $release.versionCode) {
    throw "release.json does not match plugin.json."
}
$dexHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $dex).Hash
if ($dexHash -ne $release.dexSha256) {
    throw "classes.dex hash mismatch: expected $($release.dexSha256), got $dexHash"
}

Invoke-Checked "node" @("--check", (Join-Path $plugin "main.js"))
Invoke-Checked "node" @("--check", (Join-Path $plugin "runtime.js"))
Invoke-Checked $Python @($pack, "standard", $plugin)
Invoke-Checked $Python @($pack, "build", $plugin, "--out", $dist)
$artifact = Join-Path $dist $release.artifact
Invoke-Checked $Python @($pack, "inspect", $artifact)

$zipHash = (Get-FileHash -Algorithm SHA256 -LiteralPath $artifact).Hash.ToLowerInvariant()
$sumPath = "$artifact.sha256"
$expected = "$zipHash  $($release.artifact)`n"
[IO.File]::WriteAllText($sumPath, $expected, [Text.UTF8Encoding]::new($false))
Write-Host "Built: $artifact"
Write-Host "SHA256: $zipHash"
