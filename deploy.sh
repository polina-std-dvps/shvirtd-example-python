#!/bin/bash
set -e

echo "=== Начало деплоя ==="

# Клонируем репозиторий в /opt
echo "Клонируем репозиторий..."
cd /opt
if [ ! -d "shvirtd-example-python" ]; then
    git clone https://github.com/polina-std-dvps/shvirtd-example-python.git
fi
cd shvirtd-example-python

# Запускаем проект
echo "Запускаем Docker Compose..."
docker compose up -d

# Ждём инициализации БД
echo "Ожидаем инициализацию MySQL..."
sleep 20

# Проверяем статус
echo "=== Статус контейнеров ==="
docker ps

echo "=== Деплой завершён ==="
echo "Приложение доступно по адресу: http://$(curl -s ifconfig.me):8090"
