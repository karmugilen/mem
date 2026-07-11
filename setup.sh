#!/usr/bin/env bash
# setup.sh — install mem (daily journal as latent memory for you + AI agents)
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/karmugilen/mem/main/setup.sh | bash
#   # or from a clone:
#   ./setup.sh
#   ./setup.sh --dir ~/my-journal --no-agents
#
set -euo pipefail

REPO_URL="${MEM_REPO_URL:-https://github.com/karmugilen/mem.git}"
REPO_RAW="${MEM_REPO_RAW:-https://raw.githubusercontent.com/karmugilen/mem/main}"
INSTALL_DIR="${MEM_INSTALL_DIR:-$HOME/.local/share/mem-tool}"
BIN_DIR="${MEM_BIN_DIR:-$HOME/.local/bin}"
DATA_DIR="${MEM_HOME:-$HOME/mem}"
INSTALL_AGENTS=1
CLONE_IF_NEEDED=1
NONINTERACTIVE=0

usage() {
  cat <<'EOF'
setup.sh — install mem

Options:
  --dir PATH        Journal data home (default: ~/mem). Contains journal/ + git.
  --bin-dir PATH    Where to put the mem symlink (default: ~/.local/bin)
  --install-dir PATH  Where to keep the tool source (default: ~/.local/share/mem-tool)
  --no-agents       Skip installing Claude / Grok / AGENTS instruction snippets
  --agents-only     Only (re)install agent instruction files
  --no-clone        Use files next to this script (for local/dev install)
  -y, --yes         Non-interactive (assume defaults)
  -h, --help        Show this help
EOF
}

log()  { printf '==> %s\n' "$*"; }
warn() { printf 'warn: %s\n' "$*" >&2; }
die()  { printf 'error: %s\n' "$*" >&2; exit 1; }

need_cmd() {
  command -v "$1" >/dev/null 2>&1 || die "need '$1' on PATH"
}

# --- args -------------------------------------------------------------------
while [[ $# -gt 0 ]]; do
  case "$1" in
    --dir) DATA_DIR="$2"; shift 2 ;;
    --bin-dir) BIN_DIR="$2"; shift 2 ;;
    --install-dir) INSTALL_DIR="$2"; shift 2 ;;
    --no-agents) INSTALL_AGENTS=0; shift ;;
    --agents-only) AGENTS_ONLY=1; shift ;;
    --no-clone) CLONE_IF_NEEDED=0; shift ;;
    -y|--yes) NONINTERACTIVE=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) die "unknown option: $1 (try --help)" ;;
  esac
done
AGENTS_ONLY="${AGENTS_ONLY:-0}"

# --- resolve source tree ----------------------------------------------------
SCRIPT_DIR=""
if [[ -n "${BASH_SOURCE[0]:-}" && -f "${BASH_SOURCE[0]}" ]]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

resolve_source() {
  # Prefer running from a full clone (has bin/mem)
  if [[ -n "$SCRIPT_DIR" && -f "$SCRIPT_DIR/bin/mem" ]]; then
    echo "$SCRIPT_DIR"
    return
  fi
  if [[ "$CLONE_IF_NEEDED" -eq 0 ]]; then
    die "bin/mem not found next to setup.sh (use a full clone, or drop --no-clone)"
  fi
  need_cmd git
  if [[ -f "$INSTALL_DIR/bin/mem" ]]; then
    log "updating existing install at $INSTALL_DIR"
    git -C "$INSTALL_DIR" pull --ff-only 2>/dev/null || true
    echo "$INSTALL_DIR"
    return
  fi
  log "cloning $REPO_URL → $INSTALL_DIR"
  mkdir -p "$(dirname "$INSTALL_DIR")"
  git clone --depth 1 "$REPO_URL" "$INSTALL_DIR"
  echo "$INSTALL_DIR"
}

# --- install agent instruction files ----------------------------------------
install_agents() {
  local src="$1"
  local tpl="$src/templates"
  [[ -d "$tpl" ]] || { warn "no templates/ in $src — skip agents"; return; }

  # Claude Code: global instructions + optional skill
  local claude_md="$HOME/.claude/CLAUDE.md"
  local skill_dir="$HOME/.claude/skills/mem"
  mkdir -p "$HOME/.claude" "$skill_dir" 2>/dev/null || true

  if [[ -f "$tpl/CLAUDE.md.snippet" ]]; then
    if [[ -f "$claude_md" ]] && grep -q 'mem last 7\|daily journal memory\|Journal memory (mem)' "$claude_md" 2>/dev/null; then
      log "Claude instructions already present in $claude_md"
    elif [[ -f "$claude_md" ]]; then
      {
        echo ""
        echo ""
        cat "$tpl/CLAUDE.md.snippet"
      } >> "$claude_md"
      log "appended mem instructions to $claude_md"
    else
      cat "$tpl/CLAUDE.md.snippet" > "$claude_md"
      log "wrote $claude_md"
    fi
  fi

  if [[ -f "$tpl/SKILL.md" ]]; then
    cp "$tpl/SKILL.md" "$skill_dir/SKILL.md"
    log "installed Claude skill → $skill_dir/SKILL.md"
  fi

  # Grok Build skill (if ~/.grok exists or user has grok)
  local grok_skill="$HOME/.grok/skills/mem"
  if [[ -d "$HOME/.grok" ]] || command -v grok >/dev/null 2>&1; then
    mkdir -p "$grok_skill"
    if [[ -f "$tpl/SKILL.md" ]]; then
      cp "$tpl/SKILL.md" "$grok_skill/SKILL.md"
      log "installed Grok skill → $grok_skill/SKILL.md"
    fi
  fi

  # AGENTS.md in the data home (and a copy many tools look for)
  if [[ -f "$tpl/AGENTS.md" ]]; then
    cp "$tpl/AGENTS.md" "$DATA_DIR/AGENTS.md"
    log "wrote $DATA_DIR/AGENTS.md"
  fi

  # Small README inside data home so humans open the folder and understand it
  if [[ -f "$tpl/DATA_README.md" ]]; then
    cp "$tpl/DATA_README.md" "$DATA_DIR/README.md"
  fi
}

# --- main -------------------------------------------------------------------
need_cmd python3

if [[ "$AGENTS_ONLY" -eq 1 ]]; then
  SRC="$(resolve_source)"
  install_agents "$SRC"
  log "done (agents only)"
  exit 0
fi

SRC="$(resolve_source)"
[[ -f "$SRC/bin/mem" ]] || die "bin/mem missing in $SRC"
[[ -x "$SRC/bin/mem" ]] || chmod +x "$SRC/bin/mem"

log "data home:    $DATA_DIR"
log "tool source:  $SRC"
log "bin link:     $BIN_DIR/mem"

mkdir -p "$DATA_DIR/journal" "$BIN_DIR"

# git autocommit root = data home (mem commits JOURNAL.parent)
if [[ ! -d "$DATA_DIR/.git" ]]; then
  need_cmd git
  git -C "$DATA_DIR" init -q
  # ignore Obsidian + editor junk; journal markdown is tracked
  cat > "$DATA_DIR/.gitignore" <<'EOF'
.obsidian/
.DS_Store
*~
*.swp
EOF
  git -C "$DATA_DIR" add -A
  git -C "$DATA_DIR" commit -q -m "mem: initial journal" || true
  log "initialized git repo in $DATA_DIR (autocommit on every write)"
else
  log "git repo already present in $DATA_DIR"
fi

# symlink CLI
ln -sfn "$SRC/bin/mem" "$BIN_DIR/mem"
log "linked $BIN_DIR/mem → $SRC/bin/mem"

# ensure MEM_HOME is documented for non-default paths
if [[ "$DATA_DIR" != "$HOME/mem" ]]; then
  # shell hint file
  mkdir -p "$DATA_DIR"
  cat > "$DATA_DIR/env.sh" <<EOF
# source this, or add to your shell rc:
export MEM_HOME="$DATA_DIR"
EOF
  log "non-default data dir — add to your shell rc:"
  echo "    export MEM_HOME=\"$DATA_DIR\""
fi

# PATH check — only auto-edit shell rc for the default ~/.local/bin install
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *)
    warn "$BIN_DIR is not on your current PATH"
    echo "    Add this to ~/.bashrc or ~/.zshrc:"
    echo "      export PATH=\"$BIN_DIR:\$PATH\""
    default_bin="$HOME/.local/bin"
    if [[ "$BIN_DIR" == "$default_bin" && "$NONINTERACTIVE" -eq 1 ]]; then
      for rc in "$HOME/.zshrc" "$HOME/.bashrc"; do
        if [[ -f "$rc" ]] && ! grep -qF "$BIN_DIR" "$rc" 2>/dev/null; then
          {
            echo ""
            echo "# mem CLI (added by setup.sh)"
            echo "export PATH=\"$BIN_DIR:\$PATH\""
          } >> "$rc"
          log "appended PATH export to $rc"
        fi
      done
    fi
    ;;
esac

if [[ "$INSTALL_AGENTS" -eq 1 ]]; then
  install_agents "$SRC"
fi

# export for this shell verification
export MEM_HOME="$DATA_DIR"
export PATH="$BIN_DIR:$PATH"

log "verifying..."
if ! "$BIN_DIR/mem" help >/dev/null; then
  die "mem help failed"
fi
"$BIN_DIR/mem" path
"$BIN_DIR/mem" log "mem: installed — ready to use as latent memory"

cat <<EOF

✓ mem is installed

  Journal:  $DATA_DIR/journal/
  CLI:      $BIN_DIR/mem
  Source:   $SRC

Quick start:
  mem log "myapp: got auth working"
  mem log "myapp: decided: SQLite over Postgres — single-user desktop app"
  mem task "myapp: fix JWT expiry in auth.py"
  mem last 7
  mem search decided:

Open $DATA_DIR in Obsidian as a vault if you want a GUI.

Agent tip: in a new AI coding session, run or ask for:
  mem last 7
EOF
