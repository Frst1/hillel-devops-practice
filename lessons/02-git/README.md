# Заняття 2 · Git

Стартові файли ДЗ 2. Повний покроковий опис — у конспекті заняття 2 (розділ «Домашнє завдання»).

| Файл | Що з ним робити |
|---|---|
| `process-review.template.md` | шаблон ДЗ 1. Свій `process-review.md` з ДЗ 1 кладете в `docs/process-review.md`. Не здали ДЗ 1 — скопіюйте шаблон і заповніть хоча б розділ «Контекст». |
| `shop.template.md` | шаблон опису застосунку shop → `docs/shop.md` |

Ці файли не змінюйте — копіюйте. Автоперевірка порівнює їх із тегом `lessons/02-start`.

## Коротко

```bash
git fetch upstream --tags
git switch -c hw-02 lessons/02-start
# коміт 1: docs/process-review.md
# коміт 2: docs/shop.md
# коміт 3: розділ «## Git» в AGENTS.md
git push -u origin hw-02
# PR у СВОЄМУ форку: base = <ваш-логін>/hillel-devops-practice, main ← hw-02 → Create a merge commit
git switch main && git pull
make check HW=02
```
