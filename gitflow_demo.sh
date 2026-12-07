#!/usr/bin/env bash
# Демонстрация модели Git Flow для репозитория ais-library (ЛР2, DevOps-инженер).
# Запуск: из корня репозитория, после первого клонирования/создания: bash gitflow_demo.sh
# Использует только стандартные команды git (расширение git-flow не обязательно).
set -euo pipefail

as() {  # as <login> <ФИО> <git-аргументы...> — выполнить git от имени участника
  local login=$1 name=$2; shift 2
  GIT_AUTHOR_NAME="$name" GIT_AUTHOR_EMAIL="$login@ais-library.local" \
  GIT_COMMITTER_NAME="$name" GIT_COMMITTER_EMAIL="$login@ais-library.local" git "$@"
}
G=(golnev "Гольнев Р. С."); V=(vorozhtsov "Ворожцов А. И."); S=(sobolev "Соболев К. В.")

[ -d .git ] || git init -q -b main
git rev-parse -q --verify HEAD >/dev/null || { git add -A; as "${S[@]}" commit -qm "Начальная структура проекта, README.md (refs #14)"; }

# 1. Ветка develop — интеграция следующей версии
git checkout -q -B develop main

# 2. feature-ветки: от develop, обратно в develop через --no-ff
git checkout -q -b feature/readers-registration develop
echo "# M2: регистрация читателя (ФТ02)" >> backend/apps/readers/models.py
as "${V[@]}" commit -qam "M2: регистрация читателя (refs #22)"
git checkout -q develop
as "${V[@]}" merge -q --no-ff feature/readers-registration -m "Merge feature/readers-registration into develop"
git branch -q -d feature/readers-registration

git checkout -q -b feature/issue-transaction develop
echo "# НФТ4: блокировка строки экземпляра при выдаче" >> backend/apps/circulation/services.py
as "${S[@]}" commit -qam "M4: атомарная выдача с SELECT FOR UPDATE (refs #41)"
git checkout -q develop
as "${S[@]}" merge -q --no-ff feature/issue-transaction -m "Merge feature/issue-transaction into develop"
git branch -q -d feature/issue-transaction

# 3. release-ветка: стабилизация версии 0.1.0
git checkout -q -b release/0.1.0 develop
sed -i 's/"version": "[^"]*"/"version": "0.1.0"/' frontend/package.json
as "${G[@]}" commit -qam "Выпуск 0.1.0: номер версии"
git checkout -q main
as "${G[@]}" merge -q --no-ff release/0.1.0 -m "Release 0.1.0"
as "${G[@]}" tag -a v0.1.0 -m "Версия 0.1.0: читатели, каталог, выдача"
git checkout -q develop
as "${G[@]}" merge -q --no-ff release/0.1.0 -m "Merge release/0.1.0 into develop"
git branch -q -d release/0.1.0

# 4. hotfix-ветка: срочное исправление выпущенной версии
git checkout -q -b hotfix/0.1.1 main
sed -i 's/FINE_LIMIT = 500/FINE_LIMIT = 500  # предел за одну выдачу (БП)/' backend/jobs/daily.py
as "${S[@]}" commit -qam "Исправлен комментарий предела платы (fixes #61)"
git checkout -q main
as "${S[@]}" merge -q --no-ff hotfix/0.1.1 -m "Hotfix 0.1.1"
as "${S[@]}" tag -a v0.1.1 -m "Версия 0.1.1"
git checkout -q develop
as "${S[@]}" merge -q --no-ff hotfix/0.1.1 -m "Merge hotfix/0.1.1 into develop"
git branch -q -d hotfix/0.1.1

echo; echo "Ветки:"; git branch
echo; echo "Теги:"; git tag -n1
echo; echo "История (git log --graph):"
git log --graph --oneline --decorate --all
