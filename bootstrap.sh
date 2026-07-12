#!/usr/bin/env bash
# bootstrap.sh — install the 5 sacred files in the current repo under discipline/
# Usage:  cd /path/to/your/repo && bash ~/.discipline/bootstrap.sh [language]
set -euo pipefail

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATES="$SKILL_DIR/templates"
TARGET_DIR="discipline"
LANG_CHOICE="${1:-}"
if [ -z "$LANG_CHOICE" ] && [ -e /dev/tty ]; then
  read -r -p "🌐 Idioma dos arquivos / Language for the files [pt-BR/en/...] (en): " LANG_CHOICE 2>/dev/null </dev/tty || true
fi
LANG_CHOICE="${LANG_CHOICE:-en}"

if [ ! -d "$TEMPLATES" ]; then
  echo "ERROR: templates folder not found at $TEMPLATES" >&2
  exit 1
fi

echo "Installing discipline files in: $(pwd)/$TARGET_DIR  (language: $LANG_CHOICE)"
mkdir -p "$TARGET_DIR"

# Each file is created only if missing (never overwrite existing work).
for pair in \
  "ETERNAL.md:ETERNAL_TEMPLATE.md" \
  "SPRINT.md:SPRINT_TEMPLATE.md" \
  "DIARY.md:DIARY_TEMPLATE.md" \
  "HUMAN.md:HUMAN_TEMPLATE.md" \
  "PLAN.md:PLAN_TEMPLATE.md"; do
  FILE="${pair%%:*}"; TPL="${pair##*:}"
  if [ ! -f "$TARGET_DIR/$FILE" ]; then
    cp "$TEMPLATES/$TPL" "$TARGET_DIR/$FILE"
    echo "  + created $TARGET_DIR/$FILE (template)"
  else
    echo "  = $TARGET_DIR/$FILE already exists, skipping"
  fi
done

# Language stamp (protocol rule #3): recorded once, honored by the agent everywhere.
if [ ! -f "$TARGET_DIR/.lang" ]; then
  printf "%s\n" "$LANG_CHOICE" > "$TARGET_DIR/.lang"
  sed -i.bak "s|\*\*Language:\*\* pick one and state it (technical artifacts are commonly English).|**Language:** $LANG_CHOICE (set at bootstrap — sacred files and everything discipline-related use it).|" "$TARGET_DIR/ETERNAL.md" 2>/dev/null && rm -f "$TARGET_DIR/ETERNAL.md.bak" || true
  echo "  + language stamped: $TARGET_DIR/.lang → $LANG_CHOICE"
fi

# Gitignore by default (protocol rule #3): publishing sacred files is an explicit
# decision, never an accident. One discipline/ per project — keep it out of worktrees.
if ! grep -qxF "discipline/" .gitignore 2>/dev/null; then
  printf "\n# sacred files — personal/commercial context (discipline protocol rule #3)\ndiscipline/\n" >> .gitignore
  echo "  + .gitignore: discipline/ (remova a linha se decidir publicá-los de propósito)"
fi

# DIARY rotation awareness (protocol rule #29)
N=$(ls "$TARGET_DIR"/DIARY_*.md 2>/dev/null | wc -l | tr -d ' ')
[ "$N" -gt 0 ] && echo "  i $N DIARY arquivado(s) — próximo digest rotaciona para DIARY_$((N+1)).md"

# Legacy migration: warn if sacred files exist at repo root from an older layout.
LEGACY_FOUND=0
for f in ETERNAL.md SPRINT.md DIARY.md HUMAN.md PLAN.md; do
  if [ -f "./$f" ]; then
    echo "  ! legacy $f detected at repo root (older layout)" >&2
    LEGACY_FOUND=1
  fi
done
if [ "$LEGACY_FOUND" -eq 1 ]; then
  echo >&2
  echo "Legacy files at repo root left untouched to avoid data loss." >&2
  echo "Migrate manually:  git mv ETERNAL.md SPRINT.md DIARY.md HUMAN.md PLAN.md $TARGET_DIR/" >&2
fi

echo
echo "Done. Next steps:"
echo "  1. Fill $TARGET_DIR/ETERNAL.md with your project's inviolable rules (§0 already carries the DIGEST ritual)."
echo "  2. Edit $TARGET_DIR/SPRINT.md — goal, DoD and end-of-sprint note (§1) feed protocol rule #29."
echo "  3. The global block in ~/.claude/CLAUDE.md makes every session read these files first."
