#!/bin/bash

TARGET_DIR="$1"
LOG_FILE="$1/../file_sorter.log"

touch "$LOG_FILE"

if [ -z "$TARGET_DIR" ] || [ ! -d "$TARGET_DIR" ]; then
    echo "$(date): Ошибка: Укажите существующую директорию" >> "$LOG_FILE"
    exit 1
fi

mkdir -p "$TARGET_DIR/Images" "$TARGET_DIR/Documents" "$TARGET_DIR/Other"

echo "$(date): Начало сортировки в $TARGET_DIR" >> "$LOG_FILE"

for file in "$TARGET_DIR"/*; do
    if [ -f "$file" ]; then
        FILENAME=$(basename "$file")
        case "${file##*.}" in
            jpg|jpeg|png|gif) 
                mv "$file" "$TARGET_DIR/Images/"
                echo "$(date): Перемещен $FILENAME -> Images/" >> "$LOG_FILE"
                ;;
            txt|pdf|docx|doc) 
                mv "$file" "$TARGET_DIR/Documents/"
                echo "$(date): Перемещен $FILENAME -> Documents/" >> "$LOG_FILE"
                ;;
            *)                
                mv "$file" "$TARGET_DIR/Other/"
                echo "$(date): Перемещен $FILENAME -> Other/" >> "$LOG_FILE"
                ;;
        esac
    fi
done

echo "$(date): Сортировка завершена" >> "$LOG_FILE"