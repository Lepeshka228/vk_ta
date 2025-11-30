#!/bin/bash
# Скрипт мониторинга веб-приложения
# Проверяет доступность, логирует и перезапускает при необходимости

# Загружаем конфиг
source ./monitor.conf

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') $1" >> "$LOG_FILE"
}

while true; do
    # Проверка доступности приложения
    if curl -s --head "$URL" | grep "200 OK" > /dev/null; then
        log "Application is running"
    else
        log "Application is down! Restarting..."
        # Убиваем старый процесс (если есть)
        pkill -f "$APP_CMD"
        # Перезапуск приложения
        nohup $APP_CMD > /dev/null 2>&1 &
        log "Application restarted"
    fi
    sleep "$INTERVAL"
done
