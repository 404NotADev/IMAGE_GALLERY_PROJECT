FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /code

# Устанавливаем системные зависимости, включая netcat
RUN apt-get update && apt-get install -y \
    build-essential \
    libpq-dev \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

# Копируем зависимости и устанавливаем Python-пакеты
COPY requirements.txt .
RUN pip install --upgrade pip setuptools wheel
RUN pip install -r requirements.txt
# Устанавливаем Gunicorn для продакшена
RUN pip install gunicorn

# Копируем проект
COPY . /code/

# Копируем entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# ENTRYPOINT остаётся, чтобы ждать базу
ENTRYPOINT ["/entrypoint.sh"]

# CMD запускает Gunicorn вместо встроенного runserver
CMD ["gunicorn", "image_gallery_project.wsgi:application", "--bind", "0.0.0.0:8000", "--workers", "3"]
