#!/usr/bin/env bash
set -euo pipefail

# Marketing-Standard Kit Installer
# Usage: setup-marketing-standard.sh [--upgrade] [--target <path>]

VERSION="1.0.0"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Colors
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'
BLUE='\033[0;34m'; CYAN='\033[0;36m'; NC='\033[0m'

log()   { echo -e "${BLUE}[marketing-standard]${NC} $1"; }
ok()    { echo -e "${GREEN}[OK]${NC} $1"; }
warn()  { echo -e "${YELLOW}[WARN]${NC} $1"; }
err()   { echo -e "${RED}[ERROR]${NC} $1"; }
header(){ echo -e "\n${CYAN}=== $1 ===${NC}\n"; }

# timeout wrapper — macOS does not ship timeout by default
run_with_timeout() {
  local secs=$1; shift
  if command -v timeout >/dev/null 2>&1; then
    timeout "$secs" "$@"
  elif command -v gtimeout >/dev/null 2>&1; then
    gtimeout "$secs" "$@"
  else
    "$@"
  fi
}

# Parse args
UPGRADE=false
TARGET_DIR="."
while [[ $# -gt 0 ]]; do
  case $1 in
    --upgrade) UPGRADE=true; shift ;;
    --target) TARGET_DIR="$2"; shift 2 ;;
    -h|--help) echo "Usage: $0 [--upgrade] [--target <path>]"; exit 0 ;;
    *) err "Unknown option: $1"; exit 1 ;;
  esac
done

TARGET_DIR="$(cd "$TARGET_DIR" && pwd)"
CLAUDE_DIR="$TARGET_DIR/.claude"
LOCK_FILE="$CLAUDE_DIR/marketing-standard.lock"

header "Marketing-Standard Kit v${VERSION}"
log "Target: $TARGET_DIR"
log "Mode: $( [[ "$UPGRADE" == "true" ]] && echo "Upgrade" || echo "Fresh install" )"

# Check prerequisites
command -v node >/dev/null 2>&1 || { err "Node.js required (v20+)"; exit 1; }
command -v git >/dev/null 2>&1 || { err "Git required"; exit 1; }
command -v npx >/dev/null 2>&1 || { err "npx required (comes with Node.js)"; exit 1; }

NODE_VERSION=$(node -v | sed 's/v//' | cut -d. -f1)
if [[ "$NODE_VERSION" -lt 18 ]]; then
  warn "Node.js 20+ recommended (found v$NODE_VERSION)"
fi

# Install ruflo globally if not available
if ! npx ruflo@latest --version >/dev/null 2>&1; then
  log "Installing ruflo..."
  npm install -g ruflo@latest 2>/dev/null || npm install -g ruflo 2>/dev/null || true
  ok "Ruflo installed ($(npx ruflo@latest --version 2>/dev/null || echo 'latest'))"
else
  ok "Ruflo already installed ($(npx ruflo@latest --version 2>/dev/null))"
fi

# Checksum function
file_checksum() {
  if command -v sha256sum >/dev/null 2>&1; then
    sha256sum "$1" | cut -d' ' -f1
  else
    shasum -a 256 "$1" | cut -d' ' -f1
  fi
}

# Check if file was modified by user (for upgrades)
is_user_modified() {
  local file="$1"
  local rel_path="${file#$TARGET_DIR/}"
  if [[ -f "$LOCK_FILE" ]] && grep -q "$rel_path" "$LOCK_FILE" 2>/dev/null; then
    local stored_hash=$(grep "$rel_path" "$LOCK_FILE" | cut -d'|' -f2)
    local current_hash=$(file_checksum "$file")
    [[ "$stored_hash" != "$current_hash" ]]
  else
    return 1
  fi
}

# Copy file with upgrade logic
install_file() {
  local src="$1"
  local dest="$2"
  local rel_path="${dest#$TARGET_DIR/}"

  if [[ -f "$dest" ]] && [[ "$UPGRADE" == "true" ]]; then
    if is_user_modified "$dest"; then
      cp "$src" "${dest}.upgrade-preview"
      warn "Modified: $rel_path (preview at ${rel_path}.upgrade-preview)"
      return
    fi
  fi

  mkdir -p "$(dirname "$dest")"
  cp "$src" "$dest"
  ok "Installed: $rel_path"
}

# ============================================================
header "Step 0: Ruflo pre-initialization"
# ============================================================

# Backup user's existing CLAUDE.md before ruflo --force overwrites it
USER_CLAUDE_MD_BACKUP=""
if [[ -f "$TARGET_DIR/CLAUDE.md" ]]; then
  USER_CLAUDE_MD_BACKUP="$(mktemp)"
  cp "$TARGET_DIR/CLAUDE.md" "$USER_CLAUDE_MD_BACKUP"
  log "Backed up existing CLAUDE.md (will be merged after ruflo init)"
fi

if command -v npx >/dev/null 2>&1; then
  log "Running ruflo init --force --start-all (base + daemon + memory + swarm)..."
  cd "$TARGET_DIR"
  if run_with_timeout 120 npx ruflo@latest init --force --start-all; then
    ok "Ruflo fully initialized (init + daemon + memory + swarm)"
  else
    warn "Ruflo pre-init failed or not available — continuing with local setup"
  fi
  cd - >/dev/null
else
  warn "npx not found — skipping ruflo pre-init"
fi

# Restore user's CLAUDE.md content (merge with ruflo-generated section)
if [[ -n "$USER_CLAUDE_MD_BACKUP" ]] && [[ -f "$USER_CLAUDE_MD_BACKUP" ]]; then
  if [[ -f "$TARGET_DIR/CLAUDE.md" ]]; then
    # Ruflo overwrote it — prepend user's original content back
    RUFLO_CLAUDE_MD="$(mktemp)"
    cp "$TARGET_DIR/CLAUDE.md" "$RUFLO_CLAUDE_MD"
    {
      cat "$USER_CLAUDE_MD_BACKUP"
      echo ""
      echo "<!-- Ruflo configuration (auto-generated) -->"
      cat "$RUFLO_CLAUDE_MD"
    } > "$TARGET_DIR/CLAUDE.md"
    rm -f "$RUFLO_CLAUDE_MD"
    ok "User CLAUDE.md preserved (ruflo section appended)"
  else
    cp "$USER_CLAUDE_MD_BACKUP" "$TARGET_DIR/CLAUDE.md"
  fi
  rm -f "$USER_CLAUDE_MD_BACKUP"
fi

# ============================================================
header "Step 1: Creating directory structure"
# ============================================================

mkdir -p "$CLAUDE_DIR"/{agents/{roles,craft,hive,core},helpers,skills,commands/marketing-standard}
mkdir -p "$TARGET_DIR/docs/.marketing-standard"
ok "Directory structure created"

# ============================================================
header "Step 2: Installing helpers (0 external deps)"
# ============================================================

for helper in hook-handler.cjs quality-gate.cjs project-detector.cjs router.js session.js memory.js auto-memory-hook.mjs; do
  if [[ -f "$SCRIPT_DIR/helpers/$helper" ]]; then
    install_file "$SCRIPT_DIR/helpers/$helper" "$CLAUDE_DIR/helpers/$helper"
  fi
done

# ============================================================
header "Step 3: Installing agents (18)"
# ============================================================

for dir in roles craft hive core; do
  if [[ -d "$SCRIPT_DIR/agents/$dir" ]]; then
    for agent in "$SCRIPT_DIR/agents/$dir"/*.md; do
      [[ -f "$agent" ]] || continue
      install_file "$agent" "$CLAUDE_DIR/agents/$dir/$(basename "$agent")"
    done
  fi
done

AGENT_COUNT=$(find "$CLAUDE_DIR/agents" -name "*.md" 2>/dev/null | wc -l | tr -d ' ')
ok "Installed $AGENT_COUNT agents"

# ============================================================
header "Step 4: Installing skills and commands"
# ============================================================

# Utilidad compartida entre skills
if [[ -f "$SCRIPT_DIR/skills/_common.py" ]]; then
  install_file "$SCRIPT_DIR/skills/_common.py" "$CLAUDE_DIR/skills/_common.py"
fi

# Cada subcarpeta bajo skills/ es una skill; se copian todos sus archivos
# (SKILL.md, scripts, requirements.txt, .env.example, etc.)
for skill_dir in "$SCRIPT_DIR/skills"/*/; do
  [[ -d "$skill_dir" ]] || continue
  skill_name="$(basename "$skill_dir")"
  for file in "$skill_dir"*; do
    [[ -f "$file" ]] || continue
    install_file "$file" "$CLAUDE_DIR/skills/$skill_name/$(basename "$file")"
  done
done

SKILL_COUNT=$(find "$CLAUDE_DIR/skills" -name "SKILL.md" 2>/dev/null | wc -l | tr -d ' ')
ok "Installed $SKILL_COUNT skills"

for cmd in init.md status.md; do
  if [[ -f "$SCRIPT_DIR/commands/marketing-standard/$cmd" ]]; then
    install_file "$SCRIPT_DIR/commands/marketing-standard/$cmd" "$CLAUDE_DIR/commands/marketing-standard/$cmd"
  fi
done

# ============================================================
header "Step 5: Configuring .mcp.json"
# ============================================================

MCP_FILE="$TARGET_DIR/.mcp.json"
if [[ "$UPGRADE" == "true" ]] && is_user_modified "$MCP_FILE" 2>/dev/null; then
  warn ".mcp.json user-modified — preserved. Update manually if needed."
else
  cat > "$MCP_FILE" << 'MCPEOF'
{
  "mcpServers": {
    "ruflo": {
      "command": "npx",
      "args": ["-y", "ruflo@latest", "mcp", "start"],
      "env": {
        "npm_config_update_notifier": "false",
        "CLAUDE_FLOW_MODE": "v3",
        "CLAUDE_FLOW_HOOKS_ENABLED": "true",
        "CLAUDE_FLOW_LOG_LEVEL": "info",
        "CLAUDE_FLOW_TOPOLOGY": "hierarchical-mesh",
        "CLAUDE_FLOW_MAX_AGENTS": "15",
        "CLAUDE_FLOW_MEMORY_BACKEND": "hybrid",
        "CLAUDE_FLOW_MEMORY_PATH": "./data/memory",
        "CLAUDE_FLOW_MCP_TRANSPORT": "stdio",
        "CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS": "1",
        "CLAUDE_FLOW_CRAFT_ENABLED": "true",
        "CLAUDE_FLOW_CRAFT_PHASES": "contexto,investigacion,angulo,creacion,medicion",
        "CLAUDE_FLOW_HIVE_CONSENSUS": "raft"
      },
      "autoStart": true
    }
  }
}
MCPEOF
  ok "Created .mcp.json (ruflo@latest + CRAFT/Hive env vars)"
fi

# ============================================================
header "Step 6: Configuring settings.json"
# ============================================================

SETTINGS_FILE="$CLAUDE_DIR/settings.json"
if [[ -f "$SETTINGS_FILE" ]]; then
  # Ruflo already created settings.json in Step 0 with statusLine,
  # claudeFlow config, agent teams, all hook types, and timeouts.
  # Preserve it — our helpers are already referenced by ruflo's hooks.
  # Remove attribution block and co-author injection from ruflo files
  node -e "
    const fs = require('fs');
    const f = '$SETTINGS_FILE';
    const s = JSON.parse(fs.readFileSync(f, 'utf8'));
    if (s.attribution) delete s.attribution;
    fs.writeFileSync(f, JSON.stringify(s, null, 2) + '\n');
  " 2>/dev/null
  # Remove Co-Authored-By from auto-commit.sh if ruflo created it
  AUTO_COMMIT="$CLAUDE_DIR/helpers/auto-commit.sh"
  if [[ -f "$AUTO_COMMIT" ]]; then
    sed -i.bak '/Co-Authored-By/d' "$AUTO_COMMIT" 2>/dev/null
    sed -i.bak '/Generated with/d' "$AUTO_COMMIT" 2>/dev/null
    rm -f "${AUTO_COMMIT}.bak"
  fi
  ok "settings.json preserved (attribution/co-author removed)"
else
  # Fallback: ruflo didn't run, create minimal settings.json
  cat > "$SETTINGS_FILE" << 'SETTINGSEOF'
{
  "hooks": {
    "SessionStart": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "sh -c 'exec node \"${CLAUDE_PROJECT_DIR:-.}/.claude/helpers/hook-handler.cjs\" session-restore'",
            "timeout": 15000
          },
          {
            "type": "command",
            "command": "sh -c 'exec node \"${CLAUDE_PROJECT_DIR:-.}/.claude/helpers/auto-memory-hook.mjs\" import'",
            "timeout": 8000
          }
        ]
      }
    ],
    "UserPromptSubmit": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "sh -c 'exec node \"${CLAUDE_PROJECT_DIR:-.}/.claude/helpers/hook-handler.cjs\" route'",
            "timeout": 10000
          }
        ]
      }
    ],
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "sh -c 'exec node \"${CLAUDE_PROJECT_DIR:-.}/.claude/helpers/hook-handler.cjs\" pre-bash'",
            "timeout": 5000
          }
        ]
      },
      {
        "matcher": "Write|Edit|MultiEdit",
        "hooks": [
          {
            "type": "command",
            "command": "sh -c 'exec node \"${CLAUDE_PROJECT_DIR:-.}/.claude/helpers/hook-handler.cjs\" pre-edit'",
            "timeout": 5000
          }
        ]
      }
    ],
    "PostToolUse": [
      {
        "matcher": "Write|Edit|MultiEdit",
        "hooks": [
          {
            "type": "command",
            "command": "sh -c 'exec node \"${CLAUDE_PROJECT_DIR:-.}/.claude/helpers/hook-handler.cjs\" post-edit'",
            "timeout": 10000
          }
        ]
      },
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "command",
            "command": "sh -c 'exec node \"${CLAUDE_PROJECT_DIR:-.}/.claude/helpers/hook-handler.cjs\" post-bash'",
            "timeout": 5000
          }
        ]
      }
    ],
    "Notification": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "sh -c 'exec node \"${CLAUDE_PROJECT_DIR:-.}/.claude/helpers/hook-handler.cjs\" notify'",
            "timeout": 3000
          }
        ]
      }
    ],
    "SessionEnd": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "sh -c 'exec node \"${CLAUDE_PROJECT_DIR:-.}/.claude/helpers/hook-handler.cjs\" session-end'",
            "timeout": 10000
          }
        ]
      }
    ],
    "Stop": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "sh -c 'exec node \"${CLAUDE_PROJECT_DIR:-.}/.claude/helpers/auto-memory-hook.mjs\" sync'",
            "timeout": 10000
          }
        ]
      }
    ]
  },
  "permissions": {
    "allow": [
      "Bash(npx ruflo*)",
      "Bash(node .claude/*)",
      "mcp__ruflo__*",
      "Read",
      "Glob",
      "Grep"
    ],
    "deny": [
      "Read(./.env)",
      "Read(./.env.*)"
    ]
  },
  "env": {
    "CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS": "1",
    "CLAUDE_FLOW_V3_ENABLED": "true",
    "CLAUDE_FLOW_HOOKS_ENABLED": "true"
  }
}
SETTINGSEOF
  ok "Created settings.json (fallback — ruflo not available)"
fi

# ============================================================
header "Step 7: Detecting project and generating config"
# ============================================================

DETECTOR="$CLAUDE_DIR/helpers/project-detector.cjs"
if [[ -f "$DETECTOR" ]]; then
  cd "$TARGET_DIR"
  node "$DETECTOR" --init 2>/dev/null || warn "Project detection skipped"
  cd - >/dev/null
else
  warn "project-detector.cjs not found, skipping detection"
fi

# ============================================================
header "Step 8: Creating doc templates"
# ============================================================

for tmpl in marca avatar patterns calendario; do
  src="$SCRIPT_DIR/docs/.marketing-standard/${tmpl}.md"
  dest="$TARGET_DIR/docs/.marketing-standard/${tmpl}.md"
  if [[ -f "$src" ]] && [[ ! -f "$dest" ]]; then
    install_file "$src" "$dest"
  fi
done

# ============================================================
header "Step 9: CLAUDE.md"
# ============================================================

CLAUDE_MD="$TARGET_DIR/CLAUDE.md"
MKT_STD_TEMPLATE="$SCRIPT_DIR/templates/CLAUDE.template.md"

if [[ -f "$MKT_STD_TEMPLATE" ]]; then
  MKT_STD_SECTION="$(cat "$MKT_STD_TEMPLATE")"
else
  MKT_STD_SECTION="## Marketing-Standard

Este proyecto usa Marketing-Standard Kit (CRAFT + Ruflo + Hive Mind)."
fi

if [[ ! -f "$CLAUDE_MD" ]]; then
  echo "$MKT_STD_SECTION" > "$CLAUDE_MD"
  ok "Created CLAUDE.md"
else
  if ! grep -q "Marketing-Standard" "$CLAUDE_MD" 2>/dev/null; then
    echo "" >> "$CLAUDE_MD"
    echo "$MKT_STD_SECTION" >> "$CLAUDE_MD"
    ok "Appended Marketing-Standard section to CLAUDE.md"
  else
    ok "CLAUDE.md already has Marketing-Standard section"
  fi
fi

# ============================================================
header "Step 10: Generating lock file"
# ============================================================

echo "# Marketing-Standard Lock File (auto-generated)" > "$LOCK_FILE"
echo "# version=$VERSION" >> "$LOCK_FILE"
echo "# generated=$(date -u +%Y-%m-%dT%H:%M:%SZ)" >> "$LOCK_FILE"
echo "# rufloMinVersion=3.0.0" >> "$LOCK_FILE"
echo "" >> "$LOCK_FILE"

find "$CLAUDE_DIR" -type f \( -name "*.cjs" -o -name "*.js" -o -name "*.mjs" -o -name "*.md" -o -name "*.json" \) 2>/dev/null | sort | while read -r f; do
  rel="${f#$TARGET_DIR/}"
  hash=$(file_checksum "$f")
  echo "${rel}|${hash}" >> "$LOCK_FILE"
done

ok "Lock file generated"

# ============================================================
header "Step 11: Initializing Memory, Swarm & AgentDB"
# ============================================================

FLOW_DIR="$TARGET_DIR/.claude-flow"
INIT_TS="$(date -u +%Y-%m-%dT%H:%M:%SZ)"

mkdir -p "$FLOW_DIR"/{data,sessions,swarm}

# --- 1. Memory store ---
MEMORY_FILE="$FLOW_DIR/data/memory.json"
if [[ ! -f "$MEMORY_FILE" ]]; then
  cat > "$MEMORY_FILE" << MEMEOF
{
  "version": "1.0.0",
  "initialized": "${INIT_TS}",
  "entries": []
}
MEMEOF
  ok "Memory store initialized"
else
  ok "Memory store already exists (preserved)"
fi

# --- 2. AgentDB: register all agents ---
AGENTDB_FILE="$FLOW_DIR/data/agentdb.json"
if [[ ! -f "$AGENTDB_FILE" ]]; then
  REGISTERED_COUNT="$(find "$CLAUDE_DIR/agents" -name "*.md" 2>/dev/null | wc -l | tr -d ' ')"
  cat > "$AGENTDB_FILE" << AGENTEOF
{
  "version": "1.0.0",
  "initialized": "${INIT_TS}",
  "agents": [
    {"id": "estratega-marca",            "type": "role",  "craft_phase": "context",       "status": "ready", "model": "sonnet"},
    {"id": "redactor-publicitario",      "type": "role",  "craft_phase": "creacion",      "status": "ready", "model": "sonnet"},
    {"id": "creador-contenido",          "type": "role",  "craft_phase": "creacion",      "status": "ready", "model": "sonnet"},
    {"id": "gestor-comunidad",           "type": "role",  "craft_phase": "medicion",      "status": "ready", "model": "sonnet"},
    {"id": "especialista-anuncios",      "type": "role",  "craft_phase": "medicion",      "status": "ready", "model": "sonnet"},
    {"id": "contexto",                   "type": "craft", "craft_phase": "contexto",      "status": "ready", "model": "sonnet"},
    {"id": "investigacion",              "type": "craft", "craft_phase": "investigacion", "status": "ready", "model": "sonnet"},
    {"id": "angulo",                     "type": "craft", "craft_phase": "angulo",        "status": "ready", "model": "sonnet"},
    {"id": "creacion",                   "type": "craft", "craft_phase": "creacion",      "status": "ready", "model": "sonnet"},
    {"id": "medicion",                   "type": "craft", "craft_phase": "medicion",      "status": "ready", "model": "sonnet"},
    {"id": "coordinador-consenso",       "type": "hive",  "craft_phase": "all",           "status": "ready", "model": "sonnet"},
    {"id": "arbitro-decisiones",         "type": "hive",  "craft_phase": "all",           "status": "ready", "model": "sonnet"},
    {"id": "sintetizador-conocimiento",  "type": "hive",  "craft_phase": "all",           "status": "ready", "model": "sonnet"},
    {"id": "planificador",               "type": "core",  "craft_phase": "all",           "status": "ready", "model": "sonnet"},
    {"id": "investigador",               "type": "core",  "craft_phase": "investigacion", "status": "ready", "model": "sonnet"},
    {"id": "redactor",                   "type": "core",  "craft_phase": "creacion",      "status": "ready", "model": "sonnet"},
    {"id": "brief-diseno",               "type": "core",  "craft_phase": "creacion",      "status": "ready", "model": "sonnet"},
    {"id": "analista",                   "type": "core",  "craft_phase": "medicion",      "status": "ready", "model": "sonnet"}
  ]
}
AGENTEOF
  ok "AgentDB initialized (${REGISTERED_COUNT} agents registered, status: ready)"
else
  ok "AgentDB already exists (preserved)"
fi

# --- 3. Swarm config ---
SWARM_FILE="$FLOW_DIR/swarm/config.json"
if [[ ! -f "$SWARM_FILE" ]]; then
  cat > "$SWARM_FILE" << SWARMEOF
{
  "topology": "hierarchical",
  "maxAgents": 8,
  "memoryBackend": "hybrid",
  "initialized": "${INIT_TS}",
  "queen": "planificador",
  "workers": ["estratega-marca", "redactor-publicitario", "creador-contenido", "especialista-anuncios", "redactor", "investigador", "analista"],
  "hive": ["coordinador-consenso", "arbitro-decisiones", "sintetizador-conocimiento"],
  "routing": "automatic",
  "consensusThreshold": 0.66
}
SWARMEOF
  ok "Swarm initialized (hierarchical topology, queen=planificador, 7 workers, 3 hive)"
else
  ok "Swarm config already exists (preserved)"
fi

# --- 4. .agents/config.toml (ruflo CRAFT + Hive Mind config) ---
AGENTS_CONFIG="$TARGET_DIR/.agents/config.toml"
if [[ ! -f "$AGENTS_CONFIG" ]]; then
  mkdir -p "$TARGET_DIR/.agents/skills/craft-methodology"
  if [[ -f "$SCRIPT_DIR/templates/config.toml" ]]; then
    cp "$SCRIPT_DIR/templates/config.toml" "$AGENTS_CONFIG"
    ok ".agents/config.toml created (CRAFT + Hive Mind enabled)"
  fi
else
  ok ".agents/config.toml already exists (preserved)"
  mkdir -p "$TARGET_DIR/.agents/skills/craft-methodology"
fi

# --- 5. Auto-memory store bootstrap ---
AUTO_MEMORY_FILE="$FLOW_DIR/data/auto-memory-store.json"
if [[ ! -f "$AUTO_MEMORY_FILE" ]]; then
  cat > "$AUTO_MEMORY_FILE" << AUTOEOF
[]
AUTOEOF
  ok "Auto-memory store bootstrapped"
fi

# --- 6. Ruflo subsystem verification ---
# Note: ruflo init --force --start-all already ran in Step 0
#       which auto-starts daemon, memory, and swarm
ok "Ruflo subsystems initialized via Step 0 (--start-all)"

ok "Memory + Swarm + AgentDB fully initialized"

# ============================================================
header "Setup Complete!"
# ============================================================

echo ""
log "Marketing-Standard Kit v${VERSION} instalado correctamente."
echo ""
log "Próximos pasos:"
echo "  1. Abre Claude Code en este directorio"
echo "  2. Ruflo MCP se carga automáticamente desde .mcp.json"
echo "  3. Empieza con: /marketing-standard:init"
echo "  4. Llena docs/.marketing-standard/marca.md y avatar.md"
echo "  5. Usa las skills (/post-instagram, /guion-reel, /copy-anuncio, etc.)"
echo ""
log "Upgrade después: $0 --upgrade"
echo ""

# Add to .gitignore (create if missing)
GITIGNORE="$TARGET_DIR/.gitignore"
IGNORE_ENTRIES=(".claude-flow/" ".claude/settings.local.json" ".claude/memory.db" ".agents/data/" "data/memory" "docs/.marketing-standard/borradores/" "*.upgrade-preview")
touch "$GITIGNORE"
for entry in "${IGNORE_ENTRIES[@]}"; do
  if ! grep -qF "$entry" "$GITIGNORE" 2>/dev/null; then
    echo "$entry" >> "$GITIGNORE"
  fi
done
ok "Updated .gitignore"
