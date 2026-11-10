#requires -Version 5
# Remove os checkouts paralelos criados por create-worktrees.ps1.
[CmdletBinding()]
param(
  [string]$Prefix = "par",
  [switch]$DeleteBranches
)
$ErrorActionPreference = "Stop"

$root = (git rev-parse --show-toplevel).Trim()
Set-Location $root
$repo = Split-Path $root -Leaf
$dest = Join-Path (Split-Path $root -Parent) "$repo-worktrees"
$prefixPath = Join-Path $dest "$Prefix-"

(git worktree list --porcelain) | Where-Object { $_ -like 'worktree *' } | ForEach-Object {
  $wt = $_.Substring(9)
  if ($wt -like "$prefixPath*") {
    Write-Host "remove $wt"
    git worktree remove --force $wt
  }
}
git worktree prune

if ($DeleteBranches) {
  (git for-each-ref --format='%(refname:short)' "refs/heads/$Prefix/*") | ForEach-Object {
    if ($_) { Write-Host "delete branch $_"; git branch -D $_ }
  }
}

Write-Host "Pronto."
