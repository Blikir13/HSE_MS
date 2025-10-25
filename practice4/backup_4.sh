#!/bin/bash

echo "Введите имя файла:"
read filename

if [ ! -f "$filename" ]
then
    echo "Ошибка: Файл '$filename' не существует!"
    exit 1
fi

line_count=$(( $(wc -l < "$filename") + 1 ))

echo "Количество строк в файле '$filename': $line_count"