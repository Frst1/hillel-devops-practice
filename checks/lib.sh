#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# Бібліотека автоперевірки ДЗ. Підключається з checks/hw-NN.sh:
#
#   source "$(dirname "$0")/lib.sh"
#   header "ДЗ 02 · Git"
#   section "Репозиторій"
#   check R "є README.md" "створіть README.md у корені репозиторію" 'test -f README.md'
#   check E "nginx працює" "sudo systemctl start nginx" 'systemctl is-active --quiet nginx'
#   finish
#
# R — перевірка репозиторію: працює і локально, і в GitHub Actions.
# E — перевірка середовища (ваша VM, кластер, AWS): лише локально, у GitHub Actions пропускається.
# Команда перевірки — рядок для bash, виконується з кореня репозиторію.
# Перевірки лише читають стан: нічого не створюють, не змінюють і не видаляють.
# ---------------------------------------------------------------------------
set -uo pipefail

CHECK_MODE=${CHECK_MODE:-local}   # ci — у GitHub Actions
ROOT=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
cd "$ROOT" || exit 2

_pass=0 _fail=0 _skip=0
if [[ -t 1 ]]; then G=$'\e[32m' R=$'\e[31m' Y=$'\e[33m' B=$'\e[1m' N=$'\e[0m'; else G= R= Y= B= N=; fi

header() {
  echo "${B}Автоперевірка: $1${N}"
  echo "коміт:  $(git rev-parse --short HEAD 2>/dev/null || echo —)   гілка: $(git branch --show-current 2>/dev/null || echo —)"
  echo "хост:   $(hostname 2>/dev/null || uname -n)   час: $(date '+%Y-%m-%d %H:%M:%S %Z')"
  [[ $CHECK_MODE == ci ]] && echo "режим:  GitHub Actions — перевірки середовища (E) пропускаються"
  return 0
}

section() { echo; echo "${B}── $1${N}"; }

# check KIND "що перевіряємо" "що робити, якщо червоне" 'команда'
check() {
  local kind=$1 label=$2 hint=$3 cmd=$4 out
  if [[ $kind == E && $CHECK_MODE == ci ]]; then
    echo "  ${Y}–${N} $label ${Y}(перевірка середовища — запустіть make check локально)${N}"
    _skip=$((_skip + 1)); return 0
  fi
  if out=$(bash -c "$cmd" 2>&1); then
    echo "  ${G}✔${N} $label"
    _pass=$((_pass + 1))
  else
    echo "  ${R}✘${N} $label"
    echo "      → $hint"
    [[ -n $out ]] && echo "$out" | tail -n 3 | sed 's/^/        | /'
    _fail=$((_fail + 1))
  fi
}

finish() {
  local total=$((_pass + _fail)) extra=""
  ((_skip)) && extra=", пропущено $_skip"
  echo
  if ((_fail == 0)); then
    echo "${G}${B}Готово: $_pass з $total$extra${N}"
  else
    echo "${R}${B}Не готово: $_pass з $total, червоних $_fail$extra${N}"
  fi
  echo "Здача: Коментар у LMS до завдання — посилання на коміт + цей вивід повністю."
  ((_fail == 0))
}
