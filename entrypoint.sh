#!/bin/bash
set -e

# Ждём пока база поднимется
echo "Waiting for PostgreSQL at $DB_HOST:$DB_PORT..."
until nc -z "$DB_HOST" "$DB_PORT"; do
  sleep 1
done
echo "PostgreSQL started"

# Применяем миграции
python manage.py migrate --noinput

# Собираем статику (если нужно)
python manage.py collectstatic --noinput

# Запускаем сервер
exec "$@"
