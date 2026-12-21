#!/usr/bin/env python3
"""Убирает из агентов сведения об авторе и его клиентах (для публикации)."""
import re, sys
from pathlib import Path

GENERIC = ("- О пользователе, его работе и клиентах читай в общей памяти (`profile.md`, `clients.md`). "
           "Если там пусто — не додумывай: перечисли в конце ответа, что нужно уточнить.")
RULES = [
    (re.compile(r"^- Пользователь (—|живёт).*$", re.M), GENERIC),
    (re.compile(r"узлы Рахат, Коктем"), "узлы магазинов"),
    (re.compile(r"\(Жанаозен, Актау, Алматы и т\.д\.\)"), "(малые города и областные центры, Алматы, Астана)"),
    (re.compile(r"у дома в Жанаозене"), "у дома в небольшом городе"),
    (re.compile(r"Узел «Рахат»"), "Узел «Магазин-1»"),
    (re.compile(r"`~/\.claude/agents/tsd-cleverence/kb-raw/\*\.txt`"),
     "статьи kb-raw (в эту сборку не входят — ищи на cleverence.ru)"),
]
for root in sys.argv[1:]:
    for p in Path(root).rglob("*.md"):
        s = p.read_text(encoding="utf-8")
        o = s
        for rx, rep in RULES:
            s = rx.sub(rep, s)
        if s != o:
            p.write_text(s, encoding="utf-8")
