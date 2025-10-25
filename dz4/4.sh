#!/bin/bash

hello() {
    echo "Hello, $1"
}

# Функция 2: Сложение чисел
sum() {
    result=$(( $1 + $2 ))
    echo $result
}

echo "4.1"
hello "World!"
echo ""

echo "4.2"
number1=334324
number2=4393876
result=$(sum $number1 $number2)
echo "$number1 + $number2 = $result"
echo ""
