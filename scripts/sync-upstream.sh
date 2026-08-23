#!/usr/bin/env bash
# Sync tracked skills against upstream. Shows a diff per skill.
# You decide what to keep. This script never overwrites without confirmation.
#
# Usage:
#   sync-upstream.sh              # diff all tracked skills
#   sync-upstream.sh <skill-name> # diff one skill
#   sync-upstream.sh --apply      # after review, re-run with --apply to overwrite matching skills
#
# Requires: git, awk.

set -euo pipefail

SKILLS_DIR="${SKILLS_DIR:-$HOME/.claude/skills}"
UPSTREAM_FILE="$SKILLS_DIR/UPSTREAM.md"
CACHE_DIR="${TMPDIR:-/tmp}/skills-upstream-cache"

APPLY=0
TARGET=""

for arg in "$@"; do
  case "$arg" in
    --apply) APPLY=1 ;;
    -h|--help)
      sed -n '2,10p' "$0"; exit 0 ;;
    *) TARGET="$arg" ;;
  esac
done

mkdir -p "$CACHE_DIR"

parse_upstream() {
  # Emit "<name>\t<repo>\t<path>" for each mapping line inside code fences.
  awk '
    /^```/ { infence = !infence; next }
    infence && / → / {
      match($0, / → /)
      name  = substr($0, 1, RSTART - 1)
      rest  = substr($0, RSTART + RLENGTH)
      match(rest, / : /)
      repo  = substr(rest, 1, RSTART - 1)
      path  = substr(rest, RSTART + RLENGTH)
      gsub(/^ +| +$/, "", name)
      gsub(/^ +| +$/, "", repo)
      gsub(/^ +| +$/, "", path)
      print name "\t" repo "\t" path
    }
  ' "$UPSTREAM_FILE"
}

clone_or_pull() {
  local repo="$1"
  local dest="$CACHE_DIR/$(echo "$repo" | tr '/' '_')"
  if [[ -d "$dest/.git" ]]; then
    git -C "$dest" fetch --quiet --depth 1 origin
    local branch
    branch=$(git -C "$dest" rev-parse --abbrev-ref HEAD)
    git -C "$dest" reset --hard --quiet "origin/$branch"
  else
    git clone --quiet --depth 1 "https://github.com/$repo.git" "$dest"
  fi
  echo "$dest"
}

diff_or_apply() {
  local name="$1" repo="$2" path="$3"
  local local_dir="$SKILLS_DIR/$name"
  local upstream_root
  upstream_root="$(clone_or_pull "$repo")"
  local upstream_dir="$upstream_root/$path"

  if [[ ! -d "$upstream_dir" ]]; then
    echo "  ! upstream path missing: $repo:$path"
    return
  fi
  if [[ ! -d "$local_dir" ]]; then
    echo "  ! local skill missing: $name"
    return
  fi

  local out
  out=$(diff -qr "$local_dir" "$upstream_dir" 2>/dev/null || true)
  if [[ -z "$out" ]]; then
    echo "  = $name (in sync)"
    return
  fi

  echo "  ~ $name"
  echo "$out" | sed 's/^/      /'

  if [[ $APPLY -eq 1 ]]; then
    read -r -p "      apply upstream → local for $name ? [y/N] " ans
    if [[ "$ans" == "y" || "$ans" == "Y" ]]; then
      rm -rf "$local_dir"
      cp -R "$upstream_dir" "$local_dir"
      echo "      applied."
    else
      echo "      skipped."
    fi
  fi
}

echo "skills dir: $SKILLS_DIR"
echo "upstream:   $UPSTREAM_FILE"
echo "cache:      $CACHE_DIR"
echo "mode:       $([[ $APPLY -eq 1 ]] && echo APPLY || echo DIFF-ONLY)"
echo

while IFS=$'\t' read -r name repo path; do
  [[ -n "$TARGET" && "$TARGET" != "$name" ]] && continue
  diff_or_apply "$name" "$repo" "$path"
done < <(parse_upstream)

echo
echo "done. re-run with --apply to interactively overwrite drifted skills."
