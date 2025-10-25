#!/bin/bash

echo "1. ЗАГРУЗКА ПРОЦЕССОРА:"
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1)
echo "Общая загрузка: ${CPU_USAGE}%"
echo ""

echo "2. ИСПОЛЬЗОВАНИЕ ПАМЯТИ:"
free -h

MEMORY_TOTAL=$(free | grep Mem | awk '{print $2}')
MEMORY_USED=$(free | grep Mem | awk '{print $3}')
MEMORY_PERCENT=$((MEMORY_USED * 100 / MEMORY_TOTAL))

echo "Использовано: ${MEMORY_PERCENT}%"
echo ""

if [ $MEMORY_PERCENT -gt 80 ]; then
    echo "ПРЕДУПРЕЖДЕНИЕ: Использование памяти превышает 80%!"
    echo ""
    echo "Топ-5 процессов по использованию памяти:"
    ps aux --sort=-%mem | head -6
    echo ""
fi

echo "3. ДИСКОВОЕ ПРОСТРАНСТВО:"
df -h | grep -E '^/dev/'