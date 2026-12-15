#!/usr/bin/env bash
# Link astack's skills into the places agents read skills from.
#
#   ./install.sh                    ~/.claude plus every ~/.claude_* folder
#   ./install.sh DIR [DIR ...]      only these Claude Code config folders
#
# Each skill is linked into ~/.agents/skills, which Codex, Antigravity and
# other agents read, and from there into each Claude Code config folder's
# skills/. (Not into ~/.gemini: Antigravity refuses to read a skill through
# a link out of that folder, and reads ~/.agents/skills anyway.) They
# are links, so edits to the repo take effect everywhere at once. Run it again
# after adding or removing a skill; it is safe to run any number of times.
# It never replaces a real folder, only its own links.
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"
hub="$HOME/.agents/skills"

if [ "$#" -gt 0 ]; then
  dirs=("$@")
else
  dirs=()
  for d in "$HOME/.claude" "$HOME"/.claude_* ${CLAUDE_CONFIG_DIR:+"$CLAUDE_CONFIG_DIR"}; do
    [ -d "$d" ] && dirs+=("$d")
  done
fi

link() { # link <path> <target>
  if [ -e "$1" ] && [ ! -L "$1" ]; then
    echo "skip: $1 exists and is not a link" >&2
    return
  fi
  ln -sfn "$2" "$1"
}

mkdir -p "$hub"
names=()
for skill in "$repo"/skills/*/; do
  name="$(basename "$skill")"
  names+=("$name")
  link "$hub/$name" "$repo/skills/$name"
done

# Drop links to skills that were removed from the repo.
for path in "$hub"/*; do
  [ -L "$path" ] || continue
  case "$(readlink "$path")" in
    "$repo/skills/"*) [ -e "$path" ] || rm "$path" ;;
  esac
done

for dir in "${dirs[@]}"; do
  mkdir -p "$dir/skills"
  for name in "${names[@]}"; do
    link "$dir/skills/$name" "$hub/$name"
  done
  for path in "$dir/skills"/*; do
    [ -L "$path" ] || continue
    case "$(readlink "$path")" in
      "$hub/"*) [ -e "$path" ] || rm "$path" ;;
    esac
  done
  echo "linked ${#names[@]} skills into $dir/skills"
done
echo "linked ${#names[@]} skills into $hub"

# Antigravity reads ~/.agents/skills on its own, but not when it runs with
# its own config folder (as T3 Code runs it), and it won't read skills through
# links in ~/.gemini. A skills.json entry pointing at the hub covers both.
if [ -d "$HOME/.gemini" ]; then
  f="$HOME/.gemini/config/skills.json"
  if [ ! -e "$f" ]; then
    mkdir -p "$(dirname "$f")"
    printf '{\n  "entries": [{ "path": "%s" }]\n}\n' "$hub" > "$f"
    echo "pointed Antigravity at $hub in $f"
  elif ! grep -q "\"$hub\"" "$f"; then
    echo "note: for Antigravity, add { \"path\": \"$hub\" } to the entries in $f" >&2
  fi
fi
