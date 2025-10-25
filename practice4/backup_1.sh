#!/bin/bash

echo "Как тебя зовут?"
read name

echo "Сколько тебе лет?"
read age

next_age=$((age + 1))
echo "Привет, $name! Через год тебе будет $next_age лет."