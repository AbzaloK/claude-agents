#!/bin/zsh
# Для автора репозитория: обновить агентов из своего ~/.claude/agents,
# вычистив личные данные. История запросов и общая память сюда НЕ попадают никогда.
#   ./scripts/maintainer-sync.sh          — обновить и показать изменения
#   ./scripts/maintainer-sync.sh --push   — то же + коммит и push
set -euo pipefail
REPO="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$HOME/.claude/agents"

echo "→ Копирую агентов (без kb-raw — это копии чужой документации)"
rsync -a --delete --exclude '.DS_Store' --exclude '*.bak' --exclude '.backup*' \
  --exclude 'tsd-cleverence/kb-raw/' --exclude 'tsd-cleverence/kb-index.tsv' \
  "$SRC/" "$REPO/agents/"

echo "→ Шаблон общей памяти (только правила и пустые файлы)"
cp "$HOME/.claude/shared-memory/README.md" "$REPO/shared-memory-template/README.md"
for f in profile clients 1c-frontol tsd infra dev legal accounting marketing design video photo audio texts translations business pentest decisions; do
  printf '# %s\n\n<!-- Формат строки: - [ГГГГ-ММ-ДД] (агент) факт -->\n' "$f" > "$REPO/shared-memory-template/$f.md"
done

echo "→ Убираю сведения об авторе и его клиентах"
python3 "$REPO/scripts/sanitize.py" "$REPO/agents" "$REPO/shared-memory-template"

echo "→ Проверка на личные данные"
BAD='Алимов|Жанаозен|Рахат|Коктем|rib_koktem|\babzal\b|Абзал|/Users/[A-Za-z]|@gmail\.com|@mail\.ru|ghp_|github_pat_|sk-[A-Za-z0-9]{20}|PRIVATE KEY'
if grep -rnIiE "$BAD" "$REPO" --exclude-dir=.git --exclude=maintainer-sync.sh --exclude=sanitize.py; then
  echo "⛔ Найдены личные данные (см. выше). Ничего не отправлено."; exit 2
fi
echo "   чисто"

cd "$REPO"; git add -A
echo "→ Изменения: $(git status --short | wc -l | tr -d ' ') файлов"
if [[ "${1:-}" == "--push" ]]; then
  if git diff --cached --quiet; then echo "Изменений нет."; exit 0; fi
  git commit -q -m "Обновление агентов $(date +%Y-%m-%d)"
  git push -u origin main && echo "✅ Отправлено."
fi
