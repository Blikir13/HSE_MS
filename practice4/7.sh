#!/bin/bash

add() {
    local result=$(( $1 + $2 ))
    echo $result
}

add "$1" "$2"