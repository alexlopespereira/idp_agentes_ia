#requires -Version 5
# Cria N checkouts paralelos (git worktrees), cada um em seu branch e pasta.
[CmdletBinding()]
param(
  [int]$Count = 3,
  [string]$Prefix = "par",
  [string]$BaseBranch
)
$ErrorActionPreference = "Stop"

$root = (git rev-parse --show-toplevel).Trim()
Set-Location $root
$repo = Split-Path $root -Leaf
if (-not $BaseBranch) { $BaseBranch = (git rev-parse --abbrev-ref HEAD).Trim() }
$dest = Join-Path (Split-Path $root -Parent) "$repo-worktrees"
New-Item -ItemType Directory -Force -Path $dest | Out-Null

Write-Host "Repo:        $repo"
Write-Host "Base branch: $BaseBranch"
Write-Host "Destino:     $dest`n"

$created = @()
for ($i = 1; $i -le $Count; $i++) {
  $branch = "$Prefix/$i"
  $path = Join-Path $dest "$Prefix-$i"
  if (Test-Path $path) { Write-Host "SKIP  $path (ja existe)"; continue }
  git show-ref --verify --quiet "refs/heads/$branch"
  if ($LASTEXITCODE -eq 0) {
    git worktree add $path $branch
  } else {
    git worktree add -b $branch $path $BaseBranch
  }
  $created += $path
}

Write-Host "`nWorktrees:"
git worktree list

if ($created.Count -gt 0) {
  Write-Host "`nAbra um agente em cada uma, por exemplo:"
  foreach ($p in $created) { Write-Host "  cd `"$p`"; claude" }
}
