$ErrorActionPreference = 'Stop'
$root = if ($env:DSH_HOME) { $env:DSH_HOME } else { Join-Path $env:USERPROFILE '.dsh' }
$dest = Join-Path $root '.agent-presets\game-mentor'
$stage = Join-Path $root ("game-mentor." + [guid]::NewGuid())
$backup = Join-Path $stage 'backup'
$new = Join-Path $stage 'new'
[void][IO.Directory]::CreateDirectory((Split-Path $dest))
[void][IO.Directory]::CreateDirectory($stage)
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'game-mentor') -Destination $new -Recurse -Force
foreach ($file in 'preset.yml','agent.cordis.yml','skills\game-concept\SKILL.md') {
    $item = Get-Item -LiteralPath (Join-Path $new $file)
    if ($item.PSIsContainer -or !$item.Length) { throw "Invalid file: $file ($stage)" }
}
if (Test-Path -LiteralPath $dest) {
    Move-Item -LiteralPath $dest -Destination $backup
    Write-Output "Backup: $backup"
}
try {
    Move-Item -LiteralPath $new -Destination $dest
} catch {
    if (Test-Path -LiteralPath $backup) { Move-Item -LiteralPath $backup -Destination $dest }
    throw
}
if (!(Test-Path -LiteralPath $backup)) { [IO.Directory]::Delete($stage) }
Write-Output "Installed legacy preset: $dest"
