# Task Managment API


## Описание проекта

Task Managment API это сервис для управления задачами. Платформа предоставляет возможность создавать, просматривать, обновлять и удалять задачи. Каждая задача имеет уникальный UUID, заголовок, описание, статус (`pending`, `in_progress`, `completed`) и автоматические временные метки. Сервис ведёт статистику обращений к API с помощью Redis и предоставляет эндпоинты для проверки работоспособности и сбора метрик.  
Проект полностью готов для развертывания на удаленном сервере в сети из Docker-контейнеров: контейнер приложения (FastAPI + Uvicorn), контейнер PostgreSQL, контейнер Redis, а также контейнеры для сбора логов и мониторинга (Loki, Alloy, Grafana). В проекте также настроен workflow для CI/CD с помощью GitLab CI.


## Данные, необходимые для работы с проектом:

- Переменные окружения; указываются в файле ```.env```, расположенном в корне проекта. Пример заполнения указан в файле .env.example.
```bash
APP_PORT — порт, на котором работает FastAPI (по умолчанию 8000).
LOG_LEVEL — уровень логирования (DEBUG, INFO, WARNING, ERROR).
POSTGRES_USER — имя пользователя PostgreSQL.
POSTGRES_PASSWORD — пароль пользователя PostgreSQL.
POSTGRES_DB — имя базы данных.
POSTGRES_PORT — порт PostgreSQL (по умолчанию 5432).
DATABASE_URL — полная DSN‑строка для подключения к БД (используется при локальном запуске вне Docker).
REDIS_HOST — хост Redis (при запуске в Docker указывается имя сервиса `redis`).
REDIS_PORT — порт Redis (по умолчанию 6379).
GRAFANA_PASSWORD — пароль для входа в Grafana.
```

- Секреты окружения GitLab CI:
```bash
SSH_PRIVATE_KEY — содержимое приватного SSH‑ключа для доступа к серверу деплоя.
DEPLOY_HOST — IP‑адрес или домен сервера.
DEPLOY_USER — имя пользователя на сервере для SSH‑подключения.
```


## Доступные эндпоинты::

- tasks/ (POST): создать новую задачу.
- tasks/ (GET): получить список всех задач (с поддержкой фильтрации по статусу и пагинации).
- tasks/{id}/ (GET): получить одну задачу по UUID.
- tasks/{id}/ (PUT): обновить задачу (частичное обновление).
- tasks/{id}/ (DELETE): удалить задачу.
- health/ (GET): проверить состояние сервиса, БД и Redis.
- stats/ (GET): получить статистику по задачам и количество обращений к API.


## Запуск проекта на удаленном сервере

1. Создать папку task_managment_api на сервере
```bash
mkdir task_managment_api
```
2. Перейти в папку task_managment_api
```bash
cd task_managment_api
```
3. Скопировать файл docker-compose.yml и папку config/ на сервер любым удобным способом.
4. Создать и заполнить файл .env
5. Запустить оркестр
```bash
sudo docker compose -f docker-compose.yml up -d
```


## Используемые технологии

- Python
- FastAPI
- Uvicorn
- Docker
- GitLab CI
- PostgreSQL
- SQLAlchemy
- Redis
- Pydantic
- Grafana
- Loki
- Alloy 


## Автор

[Sadykov Ilnur](https://github.com/SadykovIlnur)
