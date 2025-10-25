#!/bin/bash

echo "1.1"
for item in *; do
    [ -f "$item" ] && echo "Файл: $item"
    [ -d "$item" ] && echo "Каталог: $item"
    [ -L "$item" ] && echo "Ссылка: $item"
done

echo ""

echo "1.2"
if [ -e "$1" ]; then
    echo "'$1' существует"
else
    echo "'$1' не существует"
fi

echo ""

echo "1.3"
for item in *; do
    if [ -n "$item" ]; then
        perms=$(ls -ld "$item" | awk '{print $1 " " $3 " " $4}')
        echo "$perms $item"
    fi
done