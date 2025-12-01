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
# pid приложения
APP_PID=$!
# ждём чтобы сервер поднялся
sleep 2

while true; do
    # Проверка доступности приложения – шлем запрос, ловим ответ 200
    if curl -s "$URL" | grep -q "Hello World" > /dev/null; then
        log "Application is running"
    else
        log "Application is down! Restarting..."
        # Убиваем старый процесс (если есть)
        kill "$APP_PID" 2>/dev/null
        # Перезапуск приложения
        $APP_CMD 2>&1 | tee -a "$LOG_FILE" &
        APP_PID=$!
        log "Application restarted"
    fi
    sleep "$INTERVAL"
done
