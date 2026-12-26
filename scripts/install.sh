#!/usr/bin/env sh
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
repo_dir=$(CDPATH= cd -- "$script_dir/.." && pwd)
source_dir="$repo_dir/skills/dev-collaboration"
codex_root=${CODEX_HOME:-"$HOME/.codex"}
target_dir="$codex_root/skills/dev-collaboration"

if [ ! -f "$source_dir/SKILL.md" ]; then
  echo "The skill source is incomplete." >&2
  exit 1
fi

mkdir -p "$codex_root/skills"
rm -rf -- "$target_dir"
mkdir -p "$target_dir"
cp -R "$source_dir"/. "$target_dir"/
printf 'Installed dev-collaboration to %s\n' "$target_dir"
