#!/usr/bin/env bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target_root="${CODEX_HOME:-$HOME/.codex}"
target_dir="$target_root/skills"

"$repo_root/scripts/sync_skills.sh" >/dev/null

mkdir -p "$target_dir"

count=0

while IFS= read -r skill_dir; do
  [ -n "$skill_dir" ] || continue

  skill_name="$(basename "$skill_dir")"
  skill_target="$target_dir/$skill_name"

  rm -rf "$skill_target"
  cp -R "$skill_dir" "$skill_target"
  count=$((count + 1))
done < <(find "$repo_root/skills" -mindepth 1 -maxdepth 1 -type d | sort)

echo "Installed $count skills into $target_dir"
