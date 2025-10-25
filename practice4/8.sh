#!/bin/bash

usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

echo "Текущее использование диска: $usage%"

if [ "$usage" -gt 80 ]; then
    echo "ПРЕДУПРЕЖДЕНИЕ: Использование диска превышает $THRESHOLD%!"
    exit 1
fi