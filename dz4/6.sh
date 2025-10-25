#!/bin/bash

echo "6.1 (input.txt)"
cat input.txt
echo ""

echo "6.2 (output.txt)"
wc -l input.txt > output.txt
cat output.txt
echo ""

echo "6.3 (error.log)"
ls lalka.txt 2> error.log
cat error.log