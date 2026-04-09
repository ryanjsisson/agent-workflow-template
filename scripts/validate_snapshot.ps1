param(
  [string]$SnapshotDir = (Resolve-Path "$PSScriptRoot\..\snapshot").Path
)

$ErrorActionPreference = 'Stop'

Write-Host "Validating snapshot at: $SnapshotDir"

$agentsDir = Join-Path $SnapshotDir '.github/agents'
if (-not (Test-Path $agentsDir)) {
  throw "Missing $agentsDir"
}

python (Join-Path $PSScriptRoot '..\tools\validate_agent_frontmatter.py') $agentsDir
if ($LASTEXITCODE -ne 0) {
  throw "Snapshot validation failed (exit code $LASTEXITCODE)"
}

Write-Host "OK"