# Используем официальный Python 3.10 образ
FROM python:3.10-slim

# Рабочая директория внутри контейнера
WORKDIR /app

# Копируем файлы
COPY app/ ./app
COPY monitor/ ./monitor

# Делаем скрипт мониторинга исполняемым
RUN chmod +x monitor/monitor.sh app/app.py

# Устанавливаем необходимые утилиты
RUN apt-get update && \
    apt-get install -y curl procps && \
    rm -rf /var/lib/apt/lists/*

# Запуск скрипта мониторинга при старте контейнера
CMD ["bash", "monitor/monitor.sh"]
