#!/usr/bin/env bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target_dir="$repo_root/skills"

rm -rf "$target_dir"
mkdir -p "$target_dir"

count=0

while IFS= read -r skill_dir; do
  [ -n "$skill_dir" ] || continue

  skill_name="$(basename "$skill_dir")"
  skill_target="$target_dir/$skill_name"

  if [ ! -f "$skill_dir/SKILL.md" ]; then
    echo "Missing SKILL.md in $skill_dir" >&2
    exit 1
  fi

  if [ -e "$skill_target" ]; then
    echo "Duplicate skill name: $skill_name" >&2
    exit 1
  fi

  cp -R "$skill_dir" "$skill_target"
  count=$((count + 1))
done < <(find "$repo_root"/pm-* -path '*/skills/*' -mindepth 2 -maxdepth 2 -type d | sort)

echo "Synced $count skills into $target_dir"
