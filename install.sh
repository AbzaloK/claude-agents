#!/bin/bash
# Установка агентов Claude Code (macOS / Linux).
# Что делает:
#   1) копирует агентов в ~/.claude/agents (старые — в резервную копию);
#   2) создаёт общую память ~/.claude/shared-memory (если её ещё нет);
#   3) создаёт папку для результатов ~/Documents/Claude/Созданные файлы с подпапками по темам;
#   4) добавляет правила в ~/.claude/CLAUDE.md (блок между метками, повторная установка его обновляет).
# Ничего не скачивает из интернета и не ставит программ.
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
C="$HOME/.claude"
TS="$(date +%Y%m%d-%H%M%S)"
mkdir -p "$C"

echo "1/4 Агенты → $C/agents"
if [ -d "$C/agents" ] && [ -n "$(ls -A "$C/agents" 2>/dev/null)" ]; then
  cp -R "$C/agents" "$C/agents.backup-$TS"
  echo "    старые агенты сохранены в $C/agents.backup-$TS"
fi
mkdir -p "$C/agents"
cp -R "$HERE/agents/." "$C/agents/"

echo "2/4 Общая память → $C/shared-memory"
mkdir -p "$C/shared-memory"
for f in "$HERE/shared-memory-template/"*.md; do
  n="$(basename "$f")"
  [ -e "$C/shared-memory/$n" ] || cp "$f" "$C/shared-memory/$n"
done

echo "3/4 Папки для результатов"
OUT="$HOME/Documents/Claude/Созданные файлы"
while IFS= read -r d; do
  [ -n "$d" ] && mkdir -p "$OUT/$d"
done < "$HERE/folders.txt"
echo "    $OUT"

echo "4/4 Правила → $C/CLAUDE.md"
touch "$C/CLAUDE.md"
cp "$C/CLAUDE.md" "$C/CLAUDE.md.backup-$TS"
# убрать старый блок, если ставили раньше
awk '/<!-- claude-agents:begin -->/{skip=1} !skip{print} /<!-- claude-agents:end -->/{skip=0}' \
  "$C/CLAUDE.md" > "$C/CLAUDE.md.tmp"
{ cat "$C/CLAUDE.md.tmp"; echo; cat "$HERE/CLAUDE-agents.md"; } > "$C/CLAUDE.md"
rm -f "$C/CLAUDE.md.tmp"

echo
echo "✅ Готово. Перезапустите приложение Claude (или откройте новую сессию Claude Code)."
echo "   Разделы боковой панели: откройте новую сессию в приложении Claude (вкладка Code)"
echo "   и вставьте текст из файла SIDEBAR.md — Claude создаст их сам."
