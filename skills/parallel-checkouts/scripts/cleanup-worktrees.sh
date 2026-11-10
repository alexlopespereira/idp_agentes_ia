#!/usr/bin/env bash
# Remove os checkouts paralelos criados por create-worktrees.sh.
# Uso: cleanup-worktrees.sh [prefix] [--delete-branches]
#   prefix            prefixo usado na criacao   (default: par)
#   --delete-branches tambem apaga os branches prefix/*
set -euo pipefail

prefix="${1:-par}"
delbranches=false
for a in "$@"; do
  [ "$a" = "--delete-branches" ] && delbranches=true
done

root="$(git rev-parse --show-toplevel)"
cd "$root"
repo="$(basename "$root")"
dest="$(dirname "$root")/${repo}-worktrees"

git worktree list --porcelain | awk '/^worktree /{print $2}' | while read -r wt; do
  case "$wt" in
    "$dest/${prefix}-"*)
      printf 'remove %s\n' "$wt"
      git worktree remove --force "$wt" || true
      ;;
  esac
done
git worktree prune

if $delbranches; then
  git for-each-ref --format='%(refname:short)' "refs/heads/${prefix}/*" | while read -r b; do
    [ -n "$b" ] || continue
    printf 'delete branch %s\n' "$b"
    git branch -D "$b" || true
  done
fi

echo "Pronto."
