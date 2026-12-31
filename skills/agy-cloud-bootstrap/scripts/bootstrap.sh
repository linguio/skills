#!/usr/bin/env bash
set -euo pipefail

# Idempotent bootstrap for a fresh Antigravity cloud Linux VM.
# Never reads, prints, or stores any secrets.

SKILLS_REPO_URL="${SKILLS_REPO_URL:-https://github.com/linguio/skills.git}"
GITHUB_ROOT="${GITHUB_ROOT:-$HOME/github}"
SKILLS_DIR="$GITHUB_ROOT/skills"
THIRD_PARTY_ROOT="$GITHUB_ROOT/third-party"
WORKTREES_DIR="$GITHUB_ROOT/.worktrees"

SKIP_CLI=0
WITH_CLAUDE=0
WITH_SUPERPOWERS_CLI=0

for arg in "$@"; do
  case "$arg" in
    --skip-cli) SKIP_CLI=1 ;;
    --with-claude) WITH_CLAUDE=1 ;;
    --with-superpowers-cli) WITH_SUPERPOWERS_CLI=1 ;;
    -h|--help)
      echo "Usage: bootstrap.sh [--skip-cli] [--with-claude] [--with-superpowers-cli]"
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      exit 1
      ;;
  esac
done

link_skill() {
  local src="$1"
  local name="$2"
  rm -rf "$HOME/.agents/skills/$name"
  ln -sfn "$src" "$HOME/.agents/skills/$name"
  ln -sfn "$HOME/.agents/skills/$name" "$HOME/.codex/skills/$name"
  ln -sfn "$HOME/.agents/skills/$name" "$HOME/.claude/skills/$name"
}

sync_repo() {
  local url="$1"
  local dest="$2"
  if [ -d "$dest/.git" ]; then
    if git -C "$dest" diff --quiet && git -C "$dest" diff --cached --quiet; then
      git -C "$dest" pull --ff-only >/dev/null 2>&1 || echo "  [warn] pull skipped for $dest"
    else
      echo "  [skip] $dest has local uncommitted changes; keeping current working tree"
    fi
  else
    git clone --depth 1 "$url" "$dest" >/dev/null
  fi
}

prune_stale_links() {
  local dir
  for dir in "$HOME/.agents/skills" "$HOME/.codex/skills" "$HOME/.claude/skills"; do
    [ -d "$dir" ] || continue
    for entry in "$dir"/*; do
      [ -L "$entry" ] || continue
      if [ ! -e "$entry" ]; then
        echo "  [prune] removing stale link: $entry"
        rm -f "$entry"
      fi
    done
  done
}

echo "=== 1. Directories ==="
mkdir -p "$GITHUB_ROOT" "$THIRD_PARTY_ROOT" "$WORKTREES_DIR" \
  "$HOME/.agents/skills" "$HOME/.codex/skills" "$HOME/.claude/skills"

echo "=== 2. Sync personal skills repo ($SKILLS_DIR) ==="
sync_repo "$SKILLS_REPO_URL" "$SKILLS_DIR"

for d in "$SKILLS_DIR/skills"/*/; do
  [ -f "${d}SKILL.md" ] || continue
  name="$(basename "$d")"
  link_skill "${d%/}" "$name"
done
prune_stale_links

echo "=== 3. Sync personal-harness third-party skills ==="
MANIFEST="$SKILLS_DIR/skills/personal-harness/manifest.json"
if [ -f "$MANIFEST" ] && command -v python3 >/dev/null 2>&1; then
  while IFS=$'\t' read -r name kind repo subdir multi default_cli; do
    if [ "$kind" = "git_skill" ] || { [ "$kind" = "host_plugin" ] && [ "$WITH_SUPERPOWERS_CLI" -eq 1 ]; }; then
      dest="$THIRD_PARTY_ROOT/$name"
      echo "  -> $name ($kind)"
      sync_repo "$repo" "$dest"
      if [ "$multi" = "true" ]; then
        for sd in "$dest/$subdir"/*/; do
          [ -f "${sd}SKILL.md" ] || continue
          sname="$(basename "$sd")"
          link_skill "${sd%/}" "$sname"
        done
      else
        target="$dest/$subdir"
        if [ -f "$target/SKILL.md" ]; then
          link_skill "$target" "$name"
        else
          echo "  [warn] missing SKILL.md at $target"
        fi
      fi
    else
      echo "  -> $name ($kind: managed by host plugin; skip CLI sync)"
    fi
  done < <(python3 - "$MANIFEST" <<'PY'
import json, sys
with open(sys.argv[1], encoding="utf-8") as f:
    data = json.load(f)
for e in data.get("entries", []):
    print("\t".join([
        e.get("name", ""),
        e.get("kind", ""),
        e.get("repo", ""),
        e.get("subdir", ""),
        str(bool(e.get("multi_skill", False))).lower(),
        str(bool(e.get("install_by_default_in_cli", False))).lower(),
    ]))
PY
)
fi

if [ "$SKIP_CLI" -eq 0 ]; then
  echo "=== 4. Worker CLIs ==="
  ensure_npm_pkg() {
    local bin="$1"
    local pkg="$2"
    if command -v "$bin" >/dev/null 2>&1; then
      echo "  $bin: already installed ($("$bin" --version 2>/dev/null | head -n 1 || echo ok))"
      return
    fi
    local prefix
    prefix="$(npm config get prefix)"
    if [ ! -w "$prefix/lib/node_modules" ] && [ ! -w "$prefix" ]; then
      mkdir -p "$HOME/.npm-global"
      npm config set prefix "$HOME/.npm-global"
      export PATH="$HOME/.npm-global/bin:$PATH"
      grep -q '.npm-global/bin' "$HOME/.bashrc" 2>/dev/null || echo 'export PATH="$HOME/.npm-global/bin:$PATH"' >> "$HOME/.bashrc"
    fi
    npm install -g "$pkg" >/dev/null
    echo "  $bin: installed ($("$bin" --version 2>/dev/null | head -n 1 || echo ok))"
  }

  ensure_npm_pkg codex "@openai/codex"
  if [ "$WITH_CLAUDE" -eq 1 ]; then
    ensure_npm_pkg claude "@anthropic-ai/claude-code"
  fi
fi

echo "=== 5. Status Summary (secrets never printed) ==="
echo "  Linked skills (~/.agents/skills): $(ls -1 "$HOME/.agents/skills" | wc -l)"
command -v codex >/dev/null 2>&1 && echo "  Codex auth: $(codex login status 2>&1 | head -n 1)" || echo "  Codex: missing"
command -v gh >/dev/null 2>&1 && (gh auth status >/dev/null 2>&1 && echo "  GitHub (gh): logged in" || echo "  GitHub (gh): not logged in")
[ -n "${LINEAR_API_KEY_AGY:-}" ] && echo "  LINEAR_API_KEY_AGY: set" || echo "  LINEAR_API_KEY_AGY: unset (use raw_secret)"
[ -n "${SLACK_BOT_TOKEN:-}" ] && echo "  SLACK_BOT_TOKEN: set" || echo "  SLACK_BOT_TOKEN: unset (use http_secret)"
