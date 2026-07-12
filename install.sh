#!/usr/bin/env bash
# install.sh — the whole beginning, already begun. / o início todo, já iniciando.
# One paste installs: skills (discipline + diary-digest), diary-miner agent,
# the 29-rule protocol, the global CLAUDE.md block, bootstraps your project
# and asks your language. Idempotent: re-run to upgrade.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
say(){ printf "%b\n" "$*"; }
ask(){ local q="$1" d="$2" a=""; if [ -e /dev/tty ]; then read -r -p "$q" a 2>/dev/null </dev/tty || a=""; fi; printf "%s" "${a:-$d}"; }

say ""
say "🏛  discipline — installer"
say "──────────────────────────"

# 1) idioma / language (protocol rule #3)
LANG_CHOICE="$(ask '🌐 Idioma dos seus arquivos de disciplina / Language for your discipline files [pt-BR/en/...] (en): ' 'en')"
say "   → $LANG_CHOICE"

# 2) skills + agente
mkdir -p "$CLAUDE_DIR/skills" "$CLAUDE_DIR/agents"
cp -Rf "$REPO_DIR/skills/." "$CLAUDE_DIR/skills/"
rm -rf "$CLAUDE_DIR/skills/discipline/templates"
cp -R "$REPO_DIR/templates" "$CLAUDE_DIR/skills/discipline/templates"
cp -f "$REPO_DIR/agents/diary-miner.md" "$CLAUDE_DIR/agents/"
find "$CLAUDE_DIR/skills" -name .DS_Store -delete 2>/dev/null || true
say "✓ skills instaladas: discipline, diary-digest (+ agente diary-miner)"

# 3) protocolo — nunca sobrescreve uma edição existente
if [ -f "$CLAUDE_DIR/discipline_protocol.md" ]; then
  say "= protocolo existente preservado (a edição pública fica em $REPO_DIR/PROTOCOL.md)"
else
  cp "$REPO_DIR/PROTOCOL.md" "$CLAUDE_DIR/discipline_protocol.md"
  say "✓ protocolo instalado: ~/.claude/discipline_protocol.md (29 regras)"
fi

# 4) bloco global no CLAUDE.md — idempotente por marcador
MARK="<!-- discipline-global-block -->"
touch "$CLAUDE_DIR/CLAUDE.md"
if grep -qF "$MARK" "$CLAUDE_DIR/CLAUDE.md"; then
  say "= ~/.claude/CLAUDE.md já tem o bloco discipline"
else
  { echo ""; echo "$MARK"; cat "$REPO_DIR/skills/discipline/CLAUDE_MD_GLOBAL_BLOCK.md"; } >> "$CLAUDE_DIR/CLAUDE.md"
  say "✓ bloco discipline anexado ao ~/.claude/CLAUDE.md"
fi

# 5) bootstrap do projeto atual (nunca sobrescreve trabalho existente)
if [ "$PWD" != "$HOME" ]; then
  DEF="n"; [ -d .git ] && DEF="Y"
  GO="$(ask "📁 Bootstrap dos 5 sacred files em $PWD/discipline/? [Y/n] ($DEF): " "$DEF")"
  case "$GO" in Y|y|yes|s|sim|Sim) bash "$REPO_DIR/bootstrap.sh" "$LANG_CHOICE" ;;
    *) say "= bootstrap pulado — depois, dentro do projeto: bash ~/.discipline/bootstrap.sh" ;;
  esac
else
  say "= rodando no \$HOME — entre num projeto e rode: bash ~/.discipline/bootstrap.sh"
fi

# 6) par de memória — protocol rule #16 (cortex lembra a tarefa; Mycorrhiza lembra você)
if command -v claude >/dev/null 2>&1; then
  P="$(ask '🧠 Instalar o par de memória cortex + Mycorrhiza (rule #16)? [y/N] (N): ' 'N')"
  case "$P" in y|Y|yes|s|sim|Sim)
    git clone https://github.com/sfaustodev/cortex.git "$HOME/.cortex-mcp" 2>/dev/null || git -C "$HOME/.cortex-mcp" pull --ff-only
    claude mcp add cortex -- python3 "$HOME/.cortex-mcp/cortex_server.py" || true
    if command -v uvx >/dev/null 2>&1; then
      claude mcp add mycorrhiza -- uvx --from git+https://github.com/sfaustodev/Mycorrhiza-MCP mycorrhiza-mcp || true
    else
      say "! uvx ausente — instale uv e rode: claude mcp add mycorrhiza -- uvx --from git+https://github.com/sfaustodev/Mycorrhiza-MCP mycorrhiza-mcp"
    fi
    say "✓ par de memória configurado" ;;
  esac
fi

say ""
say "🏛  Pronto. O início todo, já iniciado. / Done. The whole beginning, already begun."
say "   Na próxima sessão, o agente que entrar num projeto com discipline/ lê os sacred files sozinho."
