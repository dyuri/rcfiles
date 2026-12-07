#!/usr/bin/env bash
set -euo pipefail

src_dir="${1:-$HOME/config/agent-stuff/skills-active}"
dst_dir="${2:-$HOME/.agents/skills}"

mkdir -p "$dst_dir"

for item in "$src_dir"/*; do
  [ -e "$item" ] || continue
  ln -sfn "$item" "$dst_dir/$(basename "$item")"
done
