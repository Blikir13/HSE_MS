#!/bin/bash

echo "Введите путь к директории:"
read directory

if [ ! -d "$directory" ]
then
    echo "Ошибка: Директория '$directory' не существует!"
    exit 1
fi

cd "$directory" || exit 1

for file in *; do
    if [ -f "$file" ]; then
        mv "$file" "backup_$file"
    fi
done