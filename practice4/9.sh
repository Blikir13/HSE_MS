#!/bin/bash

echo "Введите команду для запуска в фоне:"
read user_command

if [ -z "$user_command" ]; then
    echo "Ошибка: Команда не может быть пустой!"
    exit 1
fi

eval "$user_command" &

pid=$!

echo "Команда запущена в фоне с PID: $pid"