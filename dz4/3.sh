#!/bin/bash

echo "Введите число:"
read number

echo ""

echo "3.1"
if [ "$number" -gt 0 ]; then
    echo "Число $number - положительное"
elif [ "$number" -lt 0 ]; then
    echo "Число $number - отрицательное"
else
    echo "Число $number - это ноль"
fi

echo ""

echo "3.2"
if [ "$number" -gt 0 ]; then
    counter=1
    while [ "$counter" -le "$number" ]; do
        echo $counter
        counter=$((counter + 1))
    done
fi