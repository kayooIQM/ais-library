# АИС «Библиотека»

Учебный проект по дисциплине «Основы программной инженерии» (ГУАП, гр. 4431, вариант 7).
Автоматизированная информационная система абонемента библиотеки: читатели, каталог и фонд,
выдача и возврат, резервирование, контроль сроков и платы, отчёты и аудит.

## Команда

| Участник | Роль (ЛР2, этап I) |
|---|---|
| Гольнев Р. С. | Руководитель проектов в области ИТ |
| Ворожцов А. И. | Специалист по информационным системам |
| Соболев К. В. | DevOps-инженер |

## Архитектура

Трёхуровневая клиент-серверная: **Vue SPA → Django REST API → PostgreSQL**.
Сервер — модульный монолит: модули M1–M9 из ЛР1.

| Каталог | Модуль |
|---|---|
| `backend/apps/access` | M1 Доступ и API |
| `backend/apps/readers` | M2 Читатели |
| `backend/apps/catalog` | M3 Каталог и фонд |
| `backend/apps/circulation` | M4 Выдача и возврат |
| `backend/apps/reservations` | M5 Резервирование |
| `backend/apps/fines` | M6 Плата |
| `backend/apps/reports` | M7 Отчёты и аудит |
| `backend/jobs` | M8 Планировщик ежедневных задач |
| `backend/apps/notifications` | M9 Уведомления |
| `frontend/` | Кабинет читателя и АРМ библиотекаря |
| `db/migrations/` | Схема БД |
| `tests/` | Приёмочные и конкурентные сценарии |
| `deploy/` | Nginx, Gunicorn, cron, резервное копирование |

## Запуск (план)

```bash
python -m venv .venv && source .venv/bin/activate
pip install -r backend/requirements.txt
python backend/manage.py migrate
python backend/manage.py runserver
```

## Ветвление: Git Flow

- `main` — только выпущенные версии, каждая помечена тегом `vX.Y.Z`;
- `develop` — интеграционная ветка следующей версии;
- `feature/<задача>` — от `develop`, обратно в `develop`;
- `release/<версия>` — от `develop`, в `main` + `develop`;
- `hotfix/<версия>` — от `main`, в `main` + `develop`.

Коммиты связываются с задачами Redmine: `refs #41` или `fixes #41`.
