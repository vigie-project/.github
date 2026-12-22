#!/usr/bin/env bash
# Usage: scripts/sync-labels.sh <owner/repo>
# Idempotent: creates or updates the labels of labels.json, never deletes.
set -euo pipefail
repo="${1:?usage: sync-labels.sh <owner/repo>}"
dir="$(cd "$(dirname "$0")/.." && pwd)"
count=$(jq length "$dir/labels.json")
for i in $(seq 0 $((count - 1))); do
  name=$(jq -r ".[$i].name" "$dir/labels.json")
  color=$(jq -r ".[$i].color" "$dir/labels.json")
  desc=$(jq -r ".[$i].description" "$dir/labels.json")
  enc=$(jq -rn --arg n "$name" '$n|@uri')
  if gh api "repos/$repo/labels/$enc" >/dev/null 2>&1; then
    gh api -X PATCH "repos/$repo/labels/$enc" -f color="$color" -f description="$desc" >/dev/null
    echo "updated: $name"
  else
    gh api -X POST "repos/$repo/labels" -f name="$name" -f color="$color" -f description="$desc" >/dev/null
    echo "created: $name"
  fi
done
