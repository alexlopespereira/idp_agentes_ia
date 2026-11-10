#!/usr/bin/env bash
# Cria N checkouts paralelos (git worktrees), cada um em seu branch e pasta.
# Uso: create-worktrees.sh [count] [prefix] [base-branch]
#   count       quantidade de worktrees      (default: 3)
#   prefix      prefixo de branch/pasta      (default: par)
#   base-branch branch de onde partir        (default: branch atual)
set -euo pipefail

count="${1:-3}"
prefix="${2:-par}"

root="$(git rev-parse --show-toplevel)"
cd "$root"
repo="$(basename "$root")"
base="${3:-$(git rev-parse --abbrev-ref HEAD)}"
dest="$(dirname "$root")/${repo}-worktrees"
mkdir -p "$dest"

printf 'Repo:        %s\n' "$repo"
printf 'Base branch: %s\n' "$base"
printf 'Destino:     %s\n\n' "$dest"

created=()
for i in $(seq 1 "$count"); do
  branch="${prefix}/${i}"
  path="${dest}/${prefix}-${i}"
  if [ -e "$path" ]; then
    printf 'SKIP  %s (ja existe)\n' "$path"
    continue
  fi
  if git show-ref --verify --quiet "refs/heads/${branch}"; then
    git worktree add "$path" "$branch"
  else
    git worktree add -b "$branch" "$path" "$base"
  fi
  created+=("$path")
done

printf '\nWorktrees:\n'
git worktree list

if [ "${#created[@]}" -gt 0 ]; then
  printf '\nAbra um agente em cada uma, por exemplo:\n'
  for p in "${created[@]}"; do
    printf '  cd "%s" && claude\n' "$p"
  done
fi
