#!/bin/bash

echo "Сейчас PATH содержит:"
echo "$PATH"
echo ""

new_dir="$1"

if [ ! -d "$new_dir" ]; then
    echo "Ошибка: Папка '$new_dir' не существует!"
    exit 1
fi

export PATH="$new_dir:$PATH"

echo ""
echo "Теперь PATH содержит:"
echo "$PATH"