param(
  # scripts/ -> agent-workflow-template/ -> __.ryan/ -> workspace/ -> <repo root>
  [string]$RepoRoot = (Resolve-Path "$PSScriptRoot\..\..\..\..").Path,
  [string]$OutDir = (Resolve-Path "$PSScriptRoot\..\snapshot").Path
)

$ErrorActionPreference = 'Stop'

Write-Host "RepoRoot: $RepoRoot"
Write-Host "OutDir:   $OutDir"

# Ensure snapshot root exists
if (-not (Test-Path $OutDir)) {
  New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
}

# Clean snapshot (but keep folder)
Get-ChildItem -LiteralPath $OutDir -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force

# Create snapshot structure
New-Item -ItemType Directory -Force -Path (Join-Path $OutDir '.github/agents') | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $OutDir '.github/instructions') | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $OutDir 'planning/docs') | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $OutDir 'team/shared/knowledge') | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $OutDir 'team/agents') | Out-Null

# Copy core agent system files (no app code)
Copy-Item -Force -Path (Join-Path $RepoRoot '.github/agents/*.agent.md') -Destination (Join-Path $OutDir '.github/agents')
Copy-Item -Force -Path (Join-Path $RepoRoot '.github/copilot-instructions.md') -Destination (Join-Path $OutDir '.github')

# Optional: instruction files + PR template (safe, workflow-related)
Copy-Item -Force -Path (Join-Path $RepoRoot '.github/instructions/*.md') -Destination (Join-Path $OutDir '.github/instructions') -ErrorAction SilentlyContinue
Copy-Item -Force -Path (Join-Path $RepoRoot '.github/pull_request_template.md') -Destination (Join-Path $OutDir '.github') -ErrorAction SilentlyContinue

# Optional supporting docs that define the flow
Copy-Item -Force -Path (Join-Path $RepoRoot 'AGENTS.md') -Destination $OutDir -ErrorAction SilentlyContinue
Copy-Item -Force -Path (Join-Path $RepoRoot 'README.md') -Destination $OutDir -ErrorAction SilentlyContinue
Copy-Item -Force -Path (Join-Path $RepoRoot 'CLAUDE.md') -Destination $OutDir -ErrorAction SilentlyContinue
Copy-Item -Force -Path (Join-Path $RepoRoot 'planning/docs/github-pr-runbook.md') -Destination (Join-Path $OutDir 'planning/docs') -ErrorAction SilentlyContinue
Copy-Item -Force -Path (Join-Path $RepoRoot 'team/README.md') -Destination (Join-Path $OutDir 'team') -ErrorAction SilentlyContinue

# Shared knowledge (copy only the canonical docs we’ve been using)
$sharedDocs = @(
  'project-context.md',
  'architecture-decisions.md',
  'supabase-patterns.md',
  'workflow.md',
  'code-standards.md'
)
foreach ($doc in $sharedDocs) {
  $src = Join-Path $RepoRoot "team/shared/knowledge/$doc"
  if (Test-Path $src) {
    Copy-Item -Force -Path $src -Destination (Join-Path $OutDir 'team/shared/knowledge')
  }
}

Write-Host "Snapshot updated."