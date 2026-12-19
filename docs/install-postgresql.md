# Установка PostgreSQL в Windows 11

Учебный стенд: Windows 11 + установщик PostgreSQL от EDB (сервер, pgAdmin 4, командная строка psql).

## Этапы установки

1. Скачать установщик PostgreSQL с официального сайта [postgresql.org](https://www.postgresql.org/download/windows/) (последняя стабильная ветка 17).
2. Запустить установщик от имени администратора.
3. Выбрать компоненты: PostgreSQL Server, pgAdmin 4, Stack Builder, командная строка.
4. Указать каталог установки (по умолчанию `C:\Program Files\PostgreSQL\17`).
5. Задать пароль суперпользователя `postgres`.
6. Выбрать TCP-порт 5432 и локаль.
7. Завершить установку.

## Первоначальная настройка

1. Открыть pgAdmin 4 и подключиться к серверу `postgres`.
2. Создать базу данных `practice_db` с кодировкой UTF8:
   ```sql
   CREATE DATABASE practice_db WITH ENCODING 'UTF8';
   ```
3. Создать пользователя (роль) `app_user`:
   ```sql
   CREATE ROLE app_user WITH LOGIN PASSWORD 'app_pass';
   GRANT ALL PRIVILEGES ON DATABASE practice_db TO app_user;
   ```
4. При необходимости настроить `postgresql.conf` (параметры памяти, локализация).

## Требуемые права

- Учётная запись Windows с правами администратора (для установки сервиса).
- Свободный TCP-порт 5432.
- Пароль суперпользователя `postgres`.

## Проверка

```bash
psql -U postgres -c "SELECT version();"
```

Соединение с сервером: `localhost:5432`.