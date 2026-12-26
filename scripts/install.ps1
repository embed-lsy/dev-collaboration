param(
    [string]$TargetRoot
)

$ErrorActionPreference = 'Stop'
$repo = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$source = Join-Path $repo 'skills\dev-collaboration'
if (-not $TargetRoot) {
    $profileDir = [Environment]::GetFolderPath('UserProfile')
    $TargetRoot = Join-Path $profileDir '.codex\skills'
}
$target = [IO.Path]::GetFullPath((Join-Path $TargetRoot 'dev-collaboration'))
if (-not (Test-Path -LiteralPath (Join-Path $source 'SKILL.md') -PathType Leaf)) {
    throw 'The skill source is incomplete.'
}
if (Test-Path -LiteralPath $target) {
    $resolved = (Resolve-Path -LiteralPath $target).ProviderPath
    if ($resolved -ne $target -or ((Get-Item -LiteralPath $target -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        throw 'The skill target is not a regular directory.'
    }
    Remove-Item -LiteralPath $target -Recurse -Force
}
New-Item -ItemType Directory -Force -Path $target | Out-Null
Copy-Item -Path (Join-Path $source '*') -Destination $target -Recurse -Force
Write-Host "Installed dev-collaboration to $target"
