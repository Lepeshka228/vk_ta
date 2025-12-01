#!/bin/bash

# автоматический запуск – собирается контейнер и запускается
# сборка образа
docker build -t web-monitor .

# удаляем старый контейнер
docker rm -f web-monitor 2>/dev/null || true

# запускаем контейнер с авто-рестартом
docker run -d -p 8000:8000 --name web-monitor --restart always web-monitor

echo "Installation complete. Monitoring started via Docker."

# запускаем вывод логов
docker logs -f web-monitor
