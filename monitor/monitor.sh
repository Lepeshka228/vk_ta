#!/bin/bash
# Скрипт мониторинга веб-приложения
# Проверяет доступность, логирует и перезапускает при необходимости

# Загружаем параметры из конфига
source /app/monitor/monitor.conf

# перенаправляем и в stdout и в LOG_FILE
log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') $1" | tee -a "$LOG_FILE"
}

# Запуск приложения в фоне
$APP_CMD 2>&1 | tee -a "$LOG_FILE" &

# ждём чтобы сервер поднялся
sleep 2

while true; do
    # Проверка доступности приложения – шлем запрос, ловим ответ
    if curl -s "$URL" | grep -q "Hello World" > /dev/null; then
        log "Application is running"
    else
        log "Application is down! Restarting..."
        # Убиваем старый процесс (если есть)
        pkill -f "/app/app/app.py"
        sleep 1
        # Перезапуск приложения
        $APP_CMD 2>&1 | tee -a "$LOG_FILE" &
        log "Application restarted"
    fi
    sleep "$INTERVAL"
done
