#!/bin/bash

echo "Введите путь к директории:"
read directory

if [ ! -d "$directory" ]; then
    echo "Ошибка: Директория '$directory' не существует!"
    exit 1
fi

find "$directory" -type f -mtime +7 -delete