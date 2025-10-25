#!/bin/bash

echo "Введите путь к директории для архивирования:"
read directory

if [ ! -d "$directory" ]
then
    echo "Ошибка: Директория '$directory' не существует!"
    exit 1
fi

current_date=$(date +%Y-%m-%d)

archive_name="tar_$(basename "$directory")_${current_date}.tar.gz"

tar -czf "$archive_name" "$directory"