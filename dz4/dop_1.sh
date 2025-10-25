#!/bin/bash

SOURCE_DIR="$1"
BACKUP_DIR="$2"
LOG_FILE="${BACKUP_DIR}/backup.log"

if [ $# -ne 2 ]; then
    echo "Использование: $0 <исходная_директория> <директория_бэкапа>"
    exit 1
fi

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Ошибка: Директория $SOURCE_DIR не существует" | tee -a "$LOG_FILE"
    exit 1
fi

mkdir -p "$BACKUP_DIR"

CURRENT_DATE=$(date +"%Y-%m-%d")

echo "$(date): Начало резервного копирования из $SOURCE_DIR в $BACKUP_DIR" >> "$LOG_FILE"

FILE_COUNT=0

for file in "$SOURCE_DIR"/*; do
    if [ -f "$file" ]; then
        FILENAME=$(basename "$file")
        BACKUP_NAME="${FILENAME%.*}_${CURRENT_DATE}.${FILENAME##*.}"
        cp "$file" "$BACKUP_DIR/$BACKUP_NAME"
        if [ $? -eq 0 ]; then
            echo "$(date): Скопирован $file -> $BACKUP_DIR/$BACKUP_NAME" >> "$LOG_FILE"
            ((FILE_COUNT++))
        else
            echo "$(date): Ошибка копирования $file" >> "$LOG_FILE"
        fi
    fi
done

echo "$(date): Резервное копирование завершено. Скопировано файлов: $FILE_COUNT" >> "$LOG_FILE"
echo "Резервное копирование завершено успешно!"
echo "Скопировано файлов: $FILE_COUNT"
echo "Лог сохранен в: $LOG_FILE"